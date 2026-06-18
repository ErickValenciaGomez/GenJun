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
    public class RutasController : Controller
    {
        private GenJunCCREntities db = new GenJunCCREntities();

        // GET: Rutas
        public ActionResult Index()
        {
            var rutasDitos = db.Rutas
                            .Include(r => r.Camiones)
                            .Include(r => r.Choferes)
                            .AsEnumerable()
                            .Select(ruta => ruta.ToDTO())
                            .ToList();
            return View(rutasDitos);
        }

        // GET: Rutas/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Rutas ruta = db.Rutas.Find(id);
            if (ruta == null)
            {
                return HttpNotFound();
            }
            RutaDTO rutaDto = ruta.ToDTO();
            return View(rutaDto);
        }

        // GET: Rutas/Create
        public ActionResult Create()
        {
            var camionesDitos = db.Camiones
                                .AsEnumerable()
                                .Select(camion => camion.ToDTO());

            var choferesDtos = db.Choferes
                                .AsEnumerable()
                                .Select(camion => camion.ToDTO());

            ViewBag.IdCamion = new SelectList(camionesDitos, "IdCamion", "Descripcion");
            ViewBag.IdChofer = new SelectList(choferesDtos, "IdChofer", "NombreCompleto");
            return View();
        }

        // POST: Rutas/Create
        // Para protegerse de ataques de publicación excesiva, habilite las propiedades específicas a las que quiere enlazarse. Para obtener 
        // más detalles, vea https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "IdRuta,IdChofer,IdCamion,Origen,Destino,FechaSalida,FechaLlegada,ATiempo,Distancia")] RutaDTO rutaDto)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    Rutas ruta = rutaDto.ToModel();
                    db.Rutas.Add(ruta);
                    db.Entry(ruta).Property(x => x.FechaRegistro).IsModified = false;
                    db.SaveChanges();
                    return RedirectToAction("Index");
                }

                var camionesDitos = db.Camiones
                                    .AsEnumerable()
                                    .Select(camion => camion.ToDTO());

                var choferesDtos = db.Choferes
                                    .AsEnumerable()
                                    .Select(camion => camion.ToDTO());

                ViewBag.IdCamion = new SelectList(camionesDitos, "IdCamion", "Descripcion", rutaDto.IdCamion);
                ViewBag.IdChofer = new SelectList(choferesDtos, "IdChofer", "NombreCompleto", rutaDto.IdChofer);
                return View(rutaDto);
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Error: " + ex.Message);
                return View(rutaDto);
            }
        }

        // GET: Rutas/Edit/5
        public ActionResult Edit(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Rutas ruta = db.Rutas.Find(id);
            if (ruta == null)
            {
                return HttpNotFound();
            }

            RutaDTO rutaDto = ruta.ToDTO();
            var camionesDitos = db.Camiones
                    .AsEnumerable()
                    .Select(camion => camion.ToDTO());
            var choferesDtos = db.Choferes
                                .AsEnumerable()
                                .Select(camion => camion.ToDTO());

            ViewBag.IdCamion = new SelectList(camionesDitos, "IdCamion", "Descripcion", rutaDto.IdCamion);
            ViewBag.IdChofer = new SelectList(choferesDtos, "IdChofer", "NombreCompleto", rutaDto.IdChofer);
            return View(rutaDto);
        }

        // POST: Rutas/Edit/5
        // Para protegerse de ataques de publicación excesiva, habilite las propiedades específicas a las que quiere enlazarse. Para obtener 
        // más detalles, vea https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "IdRuta,IdChofer,IdCamion,Origen,Destino,FechaSalida,FechaLlegada,ATiempo,Distancia")] RutaDTO rutaDto)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    Rutas ruta = rutaDto.ToModel();
                    db.Entry(ruta).State = EntityState.Modified;
                    db.Entry(ruta).Property(x => x.FechaRegistro).IsModified = false;
                    db.SaveChanges();
                    return RedirectToAction("Index");
                }

                var camionesDitos = db.Camiones
                                    .AsEnumerable()
                                    .Select(camion => camion.ToDTO());
                var choferesDtos = db.Choferes
                                    .AsEnumerable()
                                    .Select(camion => camion.ToDTO());

                ViewBag.IdCamion = new SelectList(camionesDitos, "IdCamion", "Descripcion", rutaDto.IdCamion);
                ViewBag.IdChofer = new SelectList(choferesDtos, "IdChofer", "NombreCompleto", rutaDto.IdChofer);

                return View(rutaDto);
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Error: " + ex.Message);
                return View(rutaDto);
            }
        }

        // GET: Rutas/Delete/5
        public ActionResult Delete(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            Rutas ruta = db.Rutas.Find(id);
            if (ruta == null)
            {
                return HttpNotFound();
            }
            RutaDTO rutaDto = ruta.ToDTO();
            return View(rutaDto);
        }

        // POST: Rutas/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            Rutas ruta = db.Rutas.Find(id);

            if (ruta == null)
            {
                return HttpNotFound();
            }

            try
            {
                db.Rutas.Remove(ruta);
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Error: " + ex.Message);
                RutaDTO rutaDto = ruta.ToDTO();
                return View(rutaDto);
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
