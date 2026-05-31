using EcommerceAgain;
using Microsoft.AspNet.Identity;
using System.Linq;
using System.Web.Mvc;

[Authorize]
public class RoleRequestsController : Controller
{
    private readonly EcommerceDBEntities db = new EcommerceDBEntities();

    // user clicks "Request Manager" (roleName = "Manager")
    [HttpPost, ValidateAntiForgeryToken]
    public ActionResult Create(string roleName)
    {
        var userId = User.Identity.GetUserId();
        var role = db.AspNetRoles.FirstOrDefault(r => r.Name == roleName);
        if (role == null) return HttpNotFound();

        var already = db.RoleRequests.Any(rr => rr.UserId == userId && rr.RequestedRoleId == role.Id && rr.RequestStatus == "Pending");
        if (already)
        {
            TempData["Message"] = "You already have a pending request.";
            return RedirectToAction("Index", "Home");
        }

        var req = new RoleRequest
        {
            UserId = userId,
            RequestedRole = role.Name,
            RequestedRoleId = role.Id,
            IsApproved = false,
            RequestDate = System.DateTime.UtcNow,
            RequestStatus = "Pending"
        };
        db.RoleRequests.Add(req);
        db.SaveChanges();

        TempData["Message"] = "Role request submitted. An admin will review it.";
        return RedirectToAction("Index", "Home");
    }
}
