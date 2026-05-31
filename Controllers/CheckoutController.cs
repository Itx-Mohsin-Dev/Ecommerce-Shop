using System;
using System.Linq;
using System.Web.Mvc;
using EcommerceAgain;
using Microsoft.AspNet.Identity;
using System.Data.Entity;
using System.Collections.Generic;

namespace EcommerceAgain.Controllers
{
    [Authorize(Roles = "Customer")]
    public class CheckoutController : Controller
    {
        private readonly EcommerceDBEntities db = new EcommerceDBEntities();

        // GET: /Checkout
        public ActionResult Index()
        {
            var userId = User.Identity.GetUserId();
            var cart = db.Carts.FirstOrDefault(c => c.UserId == userId && c.IsActive);
            if (cart == null)
            {
                TempData["Error"] = "Cart is empty.";
                return RedirectToAction("Shop", "Products");
            }

            // ensure product + category are included so view can safely access properties
            var items = db.CartItems
                .Include(ci => ci.Product)
                .Include(ci => ci.Product.Category)
                .Where(ci => ci.CartId == cart.CartId)
                .ToList();

            decimal subtotal = 0m;
            foreach (var it in items)
            {
                if (it.Product != null)
                    subtotal += it.Product.Price * it.Quantity;
            }

            ViewBag.Subtotal = subtotal;
            return View(items); // pass items as model
        }

        // POST: /Checkout/PlaceOrder
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult PlaceOrder(string FullName, string PhoneNumber, string ShippingAddress, string paymentMethod, string DeliveryOption = "Standard")
        {
            var userId = User.Identity.GetUserId();
            var cart = db.Carts.FirstOrDefault(c => c.UserId == userId && c.IsActive);
            if (cart == null)
            {
                TempData["Error"] = "Cart not found.";
                return RedirectToAction("Shop", "Products");
            }

            var items = db.CartItems.Where(ci => ci.CartId == cart.CartId).ToList();
            if (!items.Any())
            {
                TempData["Error"] = "Cart is empty.";
                return RedirectToAction("Shop", "Products");
            }

            using (var tx = db.Database.BeginTransaction())
            {
                try
                {
                    // server-side validation & total calculation
                    decimal total = 0m;
                    foreach (var it in items)
                    {
                        var p = db.Products.Find(it.ProductId);
                        if (p == null) throw new Exception("Product not found: " + it.ProductId);
                        if (p.StockQuantity < it.Quantity) throw new Exception("Insufficient stock for " + p.Name);
                        total += p.Price * it.Quantity;
                    }

                    // create order (store shipping & phone)
                    var order = new Order
                    {
                        UserId = userId,
                        CustomerName = FullName,
                        PhoneNumber = PhoneNumber,
                        ShippingAddress = ShippingAddress,
                        DeliveryOption = DeliveryOption,
                        OrderDate = DateTime.UtcNow,
                        TotalAmount = total,
                        Status = "Placed"
                    };
                    db.Orders.Add(order);
                    db.SaveChanges();

                    // create order items & reduce stock
                    foreach (var it in items)
                    {
                        var p = db.Products.Find(it.ProductId);
                        var oi = new OrderItem
                        {
                            OrderId = order.OrderId,
                            ProductId = it.ProductId,
                            Quantity = it.Quantity,
                            Price = p.Price
                        };
                        db.OrderItems.Add(oi);
                        p.StockQuantity -= it.Quantity;
                    }
                    db.SaveChanges();

                    // create payment (simulated)
                    var payment = new Payment
                    {
                        OrderId = order.OrderId,
                        PaymentMethod = string.IsNullOrEmpty(paymentMethod) ? "COD" : paymentMethod,
                        Amount = total,
                        PaymentStatus = "Completed",
                        PaymentDate = DateTime.UtcNow,
                        TransactionId = Guid.NewGuid().ToString()
                    };
                    db.Payments.Add(payment);

                    // clear cart
                    db.CartItems.RemoveRange(items);
                    cart.IsActive = false;
                    db.SaveChanges();

                    tx.Commit();

                    // important: redirect to Confirmation so browser navigates away from Checkout page
                    return RedirectToAction("Confirmation", new { id = order.OrderId });
                }
                catch (Exception ex)
                {
                    tx.Rollback();
                    // helpful debug message in TempData (user sees redirect back to checkout)
                    TempData["Error"] = "Checkout failed: " + ex.Message;
                    return RedirectToAction("Index");
                }
            }
        }

        // GET: /Checkout/Confirmation/5
        public ActionResult Confirmation(int id)
        {
            var order = db.Orders.Find(id);
            if (order == null) return HttpNotFound();

            // load order items and include product (so view can access Product.Name safely)
            var orderItems = db.OrderItems
                .Include(oi => oi.Product)
                .Where(oi => oi.OrderId == id)
                .ToList();

            ViewBag.OrderItems = orderItems;
            var payment = db.Payments.FirstOrDefault(p => p.OrderId == id);
            ViewBag.Payment = payment;

            return View(order);
        }

        protected override void Dispose(bool disposing)
        {
            if (disposing) db.Dispose();
            base.Dispose(disposing);
        }
    }
}
