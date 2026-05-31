using EcommerceAgain;
using EcommerceAgain.Models;
using Microsoft.AspNet.Identity;
using System.Linq;
using System.Web.Mvc;

namespace EcommerceAgain.Controllers.Admin
{
    [Authorize(Roles = "Admin,Owner")]
    public class RoleApprovalController : Controller
    {
        private readonly EcommerceDBEntities db = new EcommerceDBEntities();

        public ActionResult Pending()
        {
            var pending = db.RoleRequests.Where(r => r.RequestStatus == "Pending").ToList();
            return View(pending);
        }


        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Approve(int requestId)
        {
            var req = db.RoleRequests.Find(requestId);
            if (req == null) return HttpNotFound();

            req.RequestStatus = "Approved";
            req.ApprovedByUserId = User.Identity.GetUserId();
            req.ApprovedDate = System.DateTime.UtcNow;
            db.SaveChanges();

            // Add role to user
            var role = db.AspNetRoles.FirstOrDefault(r => r.Name == req.RequestedRole);
            if (role != null)
            {
                var userStore = new Microsoft.AspNet.Identity.EntityFramework.UserStore<ApplicationUser>(new ApplicationDbContext());
                var userManager = new Microsoft.AspNet.Identity.UserManager<ApplicationUser>(userStore);
                if (!userManager.IsInRole(req.UserId, role.Name))
                {
                    userManager.AddToRole(req.UserId, role.Name);
                }
            }

            return RedirectToAction("Pending");
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Reject(int requestId, string reason)
        {
            var req = db.RoleRequests.Find(requestId);
            if (req == null) return HttpNotFound();

            req.RequestStatus = "Rejected";
            req.RejectionReason = reason;
            req.ApprovedByUserId = User.Identity.GetUserId();
            req.ApprovedDate = System.DateTime.UtcNow;
            db.SaveChanges();

            return RedirectToAction("Pending");
        }
    }

}
