using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Papeleria.BLL.Services.Core;
using Papeleria.BLL.Services.Persistence;
using Papeleria.MVC.Extensions;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Controllers
{
    public class VentaProductoController : Controller
    {
        private readonly IProductoService _productoService;
        private readonly IVentaService _ventaService;
        private readonly IVentaProductoService _ventaProductoService;
        public VentaProductoController(IProductoService productoService, IVentaService ventaService, IVentaProductoService ventaProductoService)
        {
            _productoService = productoService;
            _ventaService = ventaService;
            _ventaProductoService = ventaProductoService;
        }

        public async Task<IActionResult> Index()
        {
            return View();
        }

        public async Task<IActionResult> Create(int idVenta)
        {
            var ventas = await _ventaService.GetAllAsync();
            ViewBag.IdVenta = new SelectList(ventas, "IdVenta", "FechaCreacion");
            var productos = await _productoService.GetAllAsync();
            ViewBag.IdProducto = new SelectList(productos, "IdProducto", "Nombre");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(VentaProductoModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                await _ventaProductoService.AddAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Ocurrió un error inesperado al intentar guardar los cambios.");
                return View(model);
            }
        }
    }
}
