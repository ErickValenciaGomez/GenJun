using Microsoft.AspNetCore.Mvc;
using P12R01_Calculadora_MVC_EEVG.Models;

namespace P12R01_Calculadora_MVC_EEVG.Controllers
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

                if (modelo.Resultado == null && modelo.Operacion == "dividir")
                {
                    ViewBag.Error = "No se puede dividir por cero";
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
