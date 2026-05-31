using System.Collections.Generic;

public class CartItemViewModel
{
    public int CartItemId { get; set; }
    public int ProductId { get; set; }
    public string ProductName { get; set; }
    public decimal Price { get; set; }
    public int Quantity { get; set; }
}

public class CheckoutViewModel
{
    public List<CartItemViewModel> CartItems { get; set; }
    public decimal TotalAmount { get; set; }
    public string PaymentMethod { get; set; } // "Card", "COD", etc
    // Add address selection ids, billing/shipping preference
    public int? ShippingAddressId { get; set; }
    public int? BillingAddressId { get; set; }
}
