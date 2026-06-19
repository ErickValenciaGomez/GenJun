using Microsoft.AspNetCore.Mvc;
using P13R01_CMejorada_MVC_EEVG.Models;
using System.Diagnostics;

namespace P13R01_CMejorada_MVC_EEVG.Controllers
{
    public class HomeController : Controller
    {
        public IActionResult Index()
        {
            return View();
        }

        public IActionResult Privacy()
        {
            return View();
        }

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error()
        {
            return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
        }
    }
}
