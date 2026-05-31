using EcommerceAgain;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;

public class CartService
{
    private readonly EcommerceDBEntities _db;
    public CartService(EcommerceDBEntities db) { _db = db; }

    // Get or create the active cart for a user
    public Cart GetOrCreateActiveCart(string userId)
    {
        var cart = _db.Carts.FirstOrDefault(c => c.UserId == userId && c.IsActive);
        if (cart == null)
        {
            cart = new Cart { UserId = userId, CreatedDate = DateTime.UtcNow, IsActive = true };
            _db.Carts.Add(cart);
            _db.SaveChanges();
        }
        return cart;
    }

    public void AddToCart(string userId, int productId, int qty = 1)
    {
        var cart = GetOrCreateActiveCart(userId);
        var item = _db.CartItems.FirstOrDefault(ci => ci.CartId == cart.CartId && ci.ProductId == productId);
        if (item == null)
        {
            item = new CartItem { CartId = cart.CartId, ProductId = productId, Quantity = qty };
            _db.CartItems.Add(item);
        }
        else
        {
            item.Quantity += qty;
        }
        _db.SaveChanges();
    }

    public void RemoveFromCart(int cartItemId)
    {
        var item = _db.CartItems.Find(cartItemId);
        if (item != null)
        {
            _db.CartItems.Remove(item);
            _db.SaveChanges();
        }
    }

    // Checkout: creates order, order items, payment row, reduces stock, clears cart.
    public Order Checkout(string userId, string paymentMethod)
    {
        using (var tx = _db.Database.BeginTransaction())
        {
            try
            {
                var cart = GetOrCreateActiveCart(userId);
                var items = _db.CartItems.Include(ci => ci.Product).Where(ci => ci.CartId == cart.CartId).ToList();
                if (!items.Any()) throw new InvalidOperationException("Cart is empty.");

                decimal total = items.Sum(ci => ci.Quantity * ci.Product.Price);

                var order = new Order
                {
                    UserId = userId,
                    OrderDate = DateTime.UtcNow,
                    TotalAmount = total,
                    Status = "Pending"
                };
                _db.Orders.Add(order);
                _db.SaveChanges();

                foreach (var ci in items)
                {
                    var p = _db.Products.Find(ci.ProductId);
                    if (p.StockQuantity < ci.Quantity) throw new InvalidOperationException($"Insufficient stock for {p.Name}");
                    p.StockQuantity -= ci.Quantity;

                    var oi = new OrderItem
                    {
                        OrderId = order.OrderId,
                        ProductId = ci.ProductId,
                        Quantity = ci.Quantity,
                        Price = p.Price
                    };
                    _db.OrderItems.Add(oi);
                }

                var payment = new Payment
                {
                    OrderId = order.OrderId,
                    Amount = total,
                    PaymentMethod = paymentMethod,
                    PaymentStatus = "Pending",
                    PaymentDate = DateTime.UtcNow
                };
                _db.Payments.Add(payment);

                //// move order status history
                //_db.OrderStatusHistory.Add(new OrderStatusHistory { OrderId = order.OrderId, Status = "Created", ChangedDate = DateTime.UtcNow });

                // clear cart
                _db.CartItems.RemoveRange(items);
                cart.IsActive = false;

                _db.SaveChanges();
                tx.Commit();

                return order;
            }
            catch
            {
                tx.Rollback();
                throw;
            }
        }
    }
}
