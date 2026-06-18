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
    public class CamionesController : Controller
    {
        private GenJunCCREntities db = new GenJunCCREntities();

        // GET: Camiones
        public ActionResult Index()
        {
            List<CamionDTO> camionesDtos = db.Camiones
                                        .AsEnumerable()
                                        .Select(camion => camion.ToDTO())
                                        .ToList();
            return View(camionesDtos);
        }

        // GET: Camiones/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Camiones camion = db.Camiones.Find(id);
            if (camion == null)
            {
                return HttpNotFound();
            }
            var camionDto = camion.ToDTO();
            return View(camionDto);
        }

        // GET: Camiones/Create
        public ActionResult Create()
        {
            return View();
        }

        // POST: Camiones/Create
        // Para protegerse de ataques de publicación excesiva, habilite las propiedades específicas a las que quiere enlazarse. Para obtener 
        // más detalles, vea https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "IdCamion,Matricula,TipoCamion,Modelo,Marca,Capacidad,Kilometraje,Disponibilidad,UrlFoto")] CamionDTO camionDto)
        {
            if (ModelState.IsValid)
            {
                Camiones camion = camionDto.ToModel();
                db.Camiones.Add(camion);
                db.SaveChanges();
                return RedirectToAction("Index");
            }

            return View(camionDto);
        }

        // GET: Camiones/Edit/5
        public ActionResult Edit(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Camiones camion = db.Camiones.Find(id);
            if (camion == null)
            {
                return HttpNotFound();
            }
            CamionDTO camionDto = camion.ToDTO();
            return View(camionDto);
        }

        // POST: Camiones/Edit/5
        // Para protegerse de ataques de publicación excesiva, habilite las propiedades específicas a las que quiere enlazarse. Para obtener 
        // más detalles, vea https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "IdCamion,Matricula,TipoCamion,Modelo,Marca,Capacidad,Kilometraje,Disponibilidad,UrlFoto")] CamionDTO camionDTO)
        {
            if (ModelState.IsValid)
            {
                Camiones camion = camionDTO.ToModel();
                db.Entry(camion).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            return View(camionDTO);
        }

        // GET: Camiones/Delete/5
        public ActionResult Delete(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Camiones camion = db.Camiones.Find(id);
            if (camion == null)
            {
                return HttpNotFound();
            }
            CamionDTO camionDto = camion.ToDTO();
            return View(camionDto);
        }

        // POST: Camiones/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            Camiones camion = db.Camiones.Find(id);
            CamionDTO camionDto = camion.ToDTO();

            if (camion == null)
            {
                return HttpNotFound();
            }

            try
            {
                db.Camiones.Remove(camion);
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            catch (DbUpdateException ex)
            {
                SqlException sqlException = ex.InnerException?.InnerException as SqlException
                                   ?? ex.InnerException as SqlException;

                if (sqlException != null && sqlException.Number == 547)
                {
                    ModelState.AddModelError("", "No se puede eliminar el camión porque ya está asignado a una ruta activa.");
                    return View(camionDto);
                }

                ModelState.AddModelError("", "Ocurrió un error inesperado al intentar guardar los cambios.");
                return View(camionDto);
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Error: " + ex.Message);
                return View(camionDto);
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
