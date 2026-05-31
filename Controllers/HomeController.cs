using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using System.Data.Entity;
using EcommerceAgain;

namespace EcommerceAgain.Controllers
{
    public class HomeController : Controller
    {
        private readonly EcommerceDBEntities db = new EcommerceDBEntities();

        public ActionResult Index()
        {
            // get latest 8 products including product images and category
            var products = db.Products
                .Include(p => p.ProductImages)
                .Include(p => p.Category)
                .OrderByDescending(p => p.CreatedDate)
                .Take(8)
                .ToList();

            return View(products);
        }

        protected override void Dispose(bool disposing)
        {
            if (disposing) db.Dispose();
            base.Dispose(disposing);
        }

        public ActionResult About()
        {
            ViewBag.Message = "Your application description page.";

            return View();
        }

        public ActionResult Contact()
        {
            ViewBag.Message = "Your contact page.";

            return View();
        }
    }
}