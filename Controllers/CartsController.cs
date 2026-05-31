using System;
using System.Linq;
using System.Web.Mvc;
using EcommerceAgain;
using Microsoft.AspNet.Identity;
using System.Data.Entity;

namespace EcommerceAgain.Controllers
{
    [Authorize]
    public class CartsController : Controller
    {
        private readonly EcommerceDBEntities db = new EcommerceDBEntities();

        // GET: /Carts
        public ActionResult Index()
        {
            var userId = User.Identity.GetUserId();
            var cart = db.Carts.FirstOrDefault(c => c.UserId == userId && c.IsActive);
            if (cart == null)
            {
                ViewBag.Message = "Your cart is empty.";
                return View(new System.Collections.Generic.List<CartItem>());
            }

            var items = db.CartItems
                .Include(ci => ci.Product)
                .Include(ci => ci.Product.Category)
                .Include(ci => ci.Cart)
                .Where(ci => ci.CartId == cart.CartId)
                .ToList();

            return View(items);
        }

        // POST: /Carts/AddToCart
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult AddToCart(int productId, int quantity = 1)
        {
            var userId = User.Identity.GetUserId();

            // find or create active cart
            var cart = db.Carts.FirstOrDefault(c => c.UserId == userId && c.IsActive);
            if (cart == null)
            {
                cart = new Cart { UserId = userId, CreatedDate = DateTime.UtcNow, IsActive = true };
                db.Carts.Add(cart);
                db.SaveChanges();
            }

            // product check
            var product = db.Products.Find(productId);
            if (product == null)
            {
                TempData["Error"] = "Product not found.";
                return RedirectToAction("Shop", "Products");
            }

            var existing = db.CartItems.FirstOrDefault(ci => ci.CartId == cart.CartId && ci.ProductId == productId);
            if (existing != null)
            {
                existing.Quantity += quantity;
            }
            else
            {
                db.CartItems.Add(new CartItem { CartId = cart.CartId, ProductId = productId, Quantity = quantity });
            }

            db.SaveChanges();
            TempData["Success"] = "Added to cart.";
            return RedirectToAction("Index", "Carts");
        }

        // POST: /Carts/UpdateQuantity
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult UpdateQuantity(int cartItemId, int quantity)
        {
            try
            {
                var userId = User.Identity.GetUserId();

                // load cartitem with product & cart
                var item = db.CartItems
                    .Include(ci => ci.Product)
                    .Include(ci => ci.Cart)
                    .FirstOrDefault(ci => ci.CartItemId == cartItemId && ci.Cart.UserId == userId);

                if (item == null)
                    return Json(new { success = false, message = "Item not found or access denied." });

                if (quantity <= 0)
                {
                    // remove item
                    db.CartItems.Remove(item);
                    db.SaveChanges();

                    var subtotal = db.CartItems
                        .Include(ci => ci.Product)
                        .Where(ci => ci.Cart.UserId == userId)
                        .Sum(ci => (decimal?)(ci.Product.Price * ci.Quantity)) ?? 0m;

                    return Json(new { success = true, removed = true, newSubtotal = subtotal });
                }

                // update quantity
                item.Quantity = quantity;
                db.SaveChanges();

                decimal newTotal = (item.Product != null ? item.Product.Price * item.Quantity : 0m);

                var newSubtotalTotal = db.CartItems
                    .Include(ci => ci.Product)
                    .Where(ci => ci.Cart.UserId == userId)
                    .Sum(ci => (decimal?)(ci.Product.Price * ci.Quantity)) ?? 0m;

                return Json(new { success = true, removed = false, newTotal = newTotal, newSubtotal = newSubtotalTotal });
            }
            catch (Exception ex)
            {
                // return error to client for debugging (you can hide details in production)
                return Json(new { success = false, message = "Server error: " + ex.Message });
            }
        }

        // POST: /Carts/Remove
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Remove(int id)
        {
            var userId = User.Identity.GetUserId();

            var item = db.CartItems
                .Include(ci => ci.Cart)
                .FirstOrDefault(ci => ci.CartItemId == id && ci.Cart.UserId == userId);

            if (item != null)
            {
                db.CartItems.Remove(item);
                db.SaveChanges();
            }

            // If AJAX, return JSON for client-side removal; else do a normal redirect
            if (Request.IsAjaxRequest())
                return Json(new { success = true });

            return RedirectToAction("Index");
        }

        // POST: /Carts/Clear
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Clear()
        {
            var userId = User.Identity.GetUserId();
            var cart = db.Carts.FirstOrDefault(c => c.UserId == userId && c.IsActive);
            if (cart != null)
            {
                var items = db.CartItems.Where(ci => ci.CartId == cart.CartId).ToList();
                db.CartItems.RemoveRange(items);
                cart.IsActive = false;
                db.SaveChanges();
            }
            return RedirectToAction("Index");
        }



        protected override void Dispose(bool disposing)
        {
            if (disposing) db.Dispose();
            base.Dispose(disposing);
        }
    }
}
