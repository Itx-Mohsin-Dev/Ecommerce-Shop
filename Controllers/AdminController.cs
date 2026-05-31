using EcommerceAgain;
using System.Linq;
using System.Web.Mvc;

[Authorize(Roles = "Owner,Admin")]
public class AdminController : Controller
{
    private readonly EcommerceDBEntities db = new EcommerceDBEntities();

    public ActionResult Dashboard()
    {
        // Pending manager requests from RoleRequests table
        var pendingManagers = db.RoleRequests
            .Where(rr => rr.RequestedRole == "Manager" && rr.RequestStatus == "Pending")
            .Count();
        ViewBag.PendingManagers = pendingManagers;

        // Other counts
        ViewBag.TotalProducts = db.Products.Count();
        ViewBag.TotalCategories = db.Categories.Count();
        ViewBag.TotalOrders = db.Orders.Count();

        return View();
    }
}
