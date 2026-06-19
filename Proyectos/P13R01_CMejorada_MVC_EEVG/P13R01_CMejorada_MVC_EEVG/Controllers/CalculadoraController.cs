using Microsoft.AspNetCore.Mvc;
using P13R01_CMejorada_MVC_EEVG.Models;

namespace P13R01_CMejorada_MVC_EEVG.Controllers
{
    public class CalculadoraController : Controller
    {
        public IActionResult Index()
        {
            return View(new CalculadoraModel());
        }

        // POST: Calculadora/Calcular
        [HttpPost]
        public IActionResult Calcular(CalculadoraModel modelo)
        {
            if (ModelState.IsValid)
            {
                modelo.Calcular();

                if (modelo.Resultado == null)
                {
                    ViewBag.Error = "Operación no válida";
                }
            }

            return View("Index", modelo);
        }

        // GET: Calculadora/Limpiar
        public IActionResult Limpiar()
        {
            return RedirectToAction("Index");
        }
    }
}
