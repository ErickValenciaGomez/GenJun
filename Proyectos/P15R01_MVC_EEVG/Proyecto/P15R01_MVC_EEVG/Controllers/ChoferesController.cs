using P15R01_MVC_EEVG.DTOS;
using P15R01_MVC_EEVG.Helpers;
using P15R01_MVC_EEVG.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Data.Entity.Infrastructure;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;

namespace P15R01_MVC_EEVG.Controllers
{
    public class ChoferesController : Controller
    {
        private GenJunCCREntities db = new GenJunCCREntities();

        // GET: Choferes
        public ActionResult Index()
        {
            List<ChoferDTO> choferesDtos = db.Choferes
                                    .AsEnumerable()
                                    .Select(chofer => chofer.ToDTO())
                                    .ToList();
            return View(choferesDtos);
        }

        // GET: Choferes/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Choferes chofer = db.Choferes.Find(id);
            if (chofer == null)
            {
                return HttpNotFound();
            }
            ChoferDTO choferDto = chofer.ToDTO();
            return View(choferDto);
        }

        // GET: Choferes/Create
        public ActionResult Create()
        {
            return View();
        }

        // POST: Choferes/Create
        // Para protegerse de ataques de publicación excesiva, habilite las propiedades específicas a las que quiere enlazarse. Para obtener 
        // más detalles, vea https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "IdChofer,Nombre,ApPaterno,ApMaterno,Telefono,FechaNacimiento,Licencia,UrlFoto,Disponibilidad")] ChoferDTO choferDto)
        {
            if (ModelState.IsValid)
            {
                Choferes chofer = choferDto.ToModel();
                db.Choferes.Add(chofer);
                db.Entry(chofer).Property(x => x.FechaRegistro).IsModified = false;
                db.SaveChanges();
                return RedirectToAction("Index");
            }

            return View(choferDto);
        }

        // GET: Choferes/Edit/5
        public ActionResult Edit(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Choferes chofer = db.Choferes.Find(id);
            if (chofer == null)
            {
                return HttpNotFound();
            }
            ChoferDTO choferDto = chofer.ToDTO();
            return View(choferDto);
        }

        // POST: Choferes/Edit/5
        // Para protegerse de ataques de publicación excesiva, habilite las propiedades específicas a las que quiere enlazarse. Para obtener 
        // más detalles, vea https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "IdChofer,Nombre,ApPaterno,ApMaterno,Telefono,FechaNacimiento,Licencia,UrlFoto,Disponibilidad")] ChoferDTO choferDto)
        {
            if (ModelState.IsValid)
            {
                Choferes chofer = choferDto.ToModel();
                db.Entry(chofer).State = EntityState.Modified;
                db.Entry(chofer).Property(x => x.FechaRegistro).IsModified = false;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            return View(choferDto);
        }

        // GET: Choferes/Delete/5
        public ActionResult Delete(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Choferes chofer = db.Choferes.Find(id);
            if (chofer == null)
            {
                return HttpNotFound();
            }
            ChoferDTO choferDto = chofer.ToDTO();
            return View(choferDto);
        }

        // POST: Choferes/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            Choferes chofer = db.Choferes.Find(id);
            ChoferDTO choferDto = chofer.ToDTO();

            if (chofer == null)
            {
                return HttpNotFound();
            }

            try
            {
                db.Choferes.Remove(chofer);
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            catch (DbUpdateException ex)
            {
                SqlException sqlException = ex.InnerException?.InnerException as SqlException
                                   ?? ex.InnerException as SqlException;

                if (sqlException != null && sqlException.Number == 547)
                {
                    ModelState.AddModelError("", "No se puede eliminar el chofer porque ya está asignado a una ruta activa.");
                    return View(choferDto);
                }

                ModelState.AddModelError("", "Ocurrió un error inesperado al intentar guardar los cambios.");
                return View(choferDto);
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Error: " + ex.Message);
                return View(choferDto);
            }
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
