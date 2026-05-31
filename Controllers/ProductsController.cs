using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using EcommerceAgain;
using System.Data.SqlTypes;

namespace EcommerceAgain.Controllers
{
    [Authorize]
    public class ProductsController : Controller
    {
        private EcommerceDBEntities db = new EcommerceDBEntities();

        // ===============================
        // CUSTOMER STORE (Shop Page)
        // ===============================
        [AllowAnonymous]
        public ActionResult Shop()
        {
            var products = db.Products
                .Where(p => p.IsActive) // Only show active products in shop
                .Include(p => p.Category)
                .Include(p => p.ProductImages);

            return View(products.ToList());
        }

        // ===============================
        // ADMIN / MANAGER PANEL - SHOW ALL PRODUCTS
        // ===============================
        [Authorize(Roles = "Owner,Admin,Manager")]
        public ActionResult Index()
        {
            var products = db.Products
                .Include(p => p.Category)
                .Include(p => p.ProductImages)
                .OrderByDescending(p => p.CreatedDate)
                .ToList(); // REMOVED IsActive FILTER - Show ALL products

            return View(products);
        }

        // ===============================
        // DETAILS (shared by all roles)
        // ===============================
        [AllowAnonymous]
        public ActionResult Details(int? id)
        {
            if (id == null)
                return RedirectToAction("Shop");

            var product = db.Products
                            .Include(p => p.Category)
                            .Include(p => p.ProductImages)
                            .FirstOrDefault(p => p.ProductId == id);

            if (product == null)
                return HttpNotFound();

            return View(product);
        }

        // ===============================
        // CREATE PRODUCT (Manager/Admin/Owner)
        // ===============================
        [Authorize(Roles = "Owner,Admin,Manager")]
        public ActionResult Create()
        {
            ViewBag.Categories = new SelectList(db.Categories, "CategoryId", "CategoryName");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Roles = "Owner,Admin,Manager")]
        public ActionResult Create(Product product, HttpPostedFileBase PrimaryImage)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    // Set required properties
                    product.CreatedDate = DateTime.Now;
                    product.IsActive = true; // Ensure new products are active

                    db.Products.Add(product);
                    int recordsSaved = db.SaveChanges();

                    if (recordsSaved > 0)
                    {
                        // Handle image upload
                        if (PrimaryImage != null && PrimaryImage.ContentLength > 0)
                        {
                            string uploadsFolder = "~/Content/Images/Uploads/";
                            string physicalPath = Server.MapPath(uploadsFolder);

                            // Create directory if it doesn't exist
                            if (!Directory.Exists(physicalPath))
                                Directory.CreateDirectory(physicalPath);

                            string fileName = Guid.NewGuid().ToString() + Path.GetExtension(PrimaryImage.FileName);
                            string fullPath = Path.Combine(physicalPath, fileName);
                            PrimaryImage.SaveAs(fullPath);

                            var productImage = new ProductImage
                            {
                                ProductId = product.ProductId,
                                ImageUrl = uploadsFolder + fileName,
                                IsPrimary = true
                            };
                            db.ProductImages.Add(productImage);
                            db.SaveChanges();
                        }

                        TempData["SuccessMessage"] = $"Product '{product.Name}' created successfully!";
                        return RedirectToAction("Index");
                    }
                }
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Error creating product: " + ex.Message);
            }

            // Repopulate categories if failed
            ViewBag.Categories = new SelectList(db.Categories, "CategoryId", "CategoryName", product.CategoryId);
            return View(product);
        }

        // ===============================
        // EDIT PRODUCT
        // ===============================
        [Authorize(Roles = "Owner,Admin,Manager")]
        public ActionResult Edit(int? id)
        {
            if (id == null)
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);

            var product = db.Products
                .Include(p => p.Category)
                .Include(p => p.ProductImages)
                .FirstOrDefault(p => p.ProductId == id);

            if (product == null)
                return HttpNotFound();

            ViewBag.Categories = new SelectList(db.Categories, "CategoryId", "CategoryName", product.CategoryId);
            return View(product);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Roles = "Owner,Admin,Manager")]
        public ActionResult Edit(Product product, HttpPostedFileBase AddImage)
        {
            if (ModelState.IsValid)
            {
                var existingProduct = db.Products
                                        .Include(p => p.ProductImages)
                                        .FirstOrDefault(p => p.ProductId == product.ProductId);

                if (existingProduct == null)
                    return HttpNotFound();

                // Update product fields
                existingProduct.Name = product.Name;
                existingProduct.Description = product.Description;
                existingProduct.Price = product.Price;
                existingProduct.StockQuantity = product.StockQuantity;
                existingProduct.CategoryId = product.CategoryId;
                existingProduct.IsActive = product.IsActive;

                // Handle image upload
                if (AddImage != null && AddImage.ContentLength > 0)
                {
                    // Delete old primary images
                    var oldPrimaryImages = existingProduct.ProductImages.Where(i => i.IsPrimary).ToList();
                    foreach (var oldImg in oldPrimaryImages)
                    {
                        string oldPath = Server.MapPath(oldImg.ImageUrl);
                        if (System.IO.File.Exists(oldPath))
                            System.IO.File.Delete(oldPath);
                        db.ProductImages.Remove(oldImg);
                    }

                    // Save new image
                    string uploadsFolder = "~/Content/Images/Uploads/";
                    string physicalPath = Server.MapPath(uploadsFolder);
                    if (!Directory.Exists(physicalPath))
                        Directory.CreateDirectory(physicalPath);

                    string fileName = Guid.NewGuid().ToString() + Path.GetExtension(AddImage.FileName);
                    string fullPath = Path.Combine(physicalPath, fileName);
                    AddImage.SaveAs(fullPath);

                    var newImg = new ProductImage
                    {
                        ProductId = existingProduct.ProductId,
                        ImageUrl = uploadsFolder + fileName,
                        IsPrimary = true
                    };
                    db.ProductImages.Add(newImg);
                }

                db.SaveChanges();
                TempData["SuccessMessage"] = $"Product '{product.Name}' updated successfully!";
                return RedirectToAction("Index");
            }

            ViewBag.Categories = new SelectList(db.Categories, "CategoryId", "CategoryName", product.CategoryId);
            return View(product);
        }

        // ===============================
        // DELETE PRODUCT (Soft Delete)
        // ===============================
        [Authorize(Roles = "Owner,Admin")]
        public ActionResult Delete(int? id)
        {
            if (id == null)
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);

            var product = db.Products
                .Include(p => p.Category)
                .FirstOrDefault(p => p.ProductId == id);

            if (product == null)
                return HttpNotFound();

            return View(product);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        [Authorize(Roles = "Owner,Admin")]
        public ActionResult DeleteConfirmed(int id)
        {
            var product = db.Products.Find(id);
            if (product != null)
            {
                product.IsActive = false; // Soft delete
                db.SaveChanges();
                TempData["SuccessMessage"] = $"Product '{product.Name}' has been deactivated!";
            }

            return RedirectToAction("Index");
        }

        // ===============================
        // RESTORE PRODUCT
        // ===============================
        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Roles = "Owner,Admin")]
        public ActionResult Restore(int id)
        {
            var product = db.Products.Find(id);
            if (product != null)
            {
                product.IsActive = true;
                db.SaveChanges();
                TempData["SuccessMessage"] = $"Product '{product.Name}' has been restored!";
            }

            return RedirectToAction("Index");
        }

        protected override void Dispose(bool disposing)
        {
            if (disposing)
            {
                db.Dispose();
            }
            base.Dispose(disposing);
        }
    }
}