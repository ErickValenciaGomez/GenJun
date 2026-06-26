using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Papeleria.BLL.Services.Core;
using Papeleria.BLL.Services.Persistence;
using Papeleria.MVC.Extensions;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Controllers
{
    public class VentaController : Controller
    {
        private readonly IVentaService _ventaService;
        private readonly IClienteService _clienteService;
        public VentaController(IVentaService ventaService, IClienteService clienteService)
        {
            _ventaService = ventaService;
            _clienteService = clienteService;
        }
        // GET: VentaController
        public async Task<IActionResult> Index()
        {
            var ventas = await _ventaService.GetAllAsync();
            var models = ventas.ToModelList();
            return View(models);
        }

        // GET: VentaController/Details/5
        public async Task<IActionResult> Details(int id)
        {
            var venta = await _ventaService.GetByIdAsync(id);
            var model = venta.ToModel();
            return View(model);
        }

        // GET: VentaController/Create
        public async Task<IActionResult> Create()
        {
            var clientes = await _clienteService.GetAllAsync();
            ViewBag.IdCliente = new SelectList(clientes, "IdCliente", "Nombre");
            return View();
        }

        // POST: VentaController/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("IdVenta,Total,IdCliente")]VentaModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                domain.FechaCreacion = DateTime.UtcNow;
                domain.IdVentaEstado = 1;
                await _ventaService.AddAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", $"Ocurrió un error: {ex.Message}");
                return View(model);
            }
        }

        // GET: VentaController/Edit/5
        public async Task<IActionResult> Edit(int id)
        {
            var venta = await _ventaService.GetByIdAsync(id);
            var model = venta.ToModel();
            var clientes = await _clienteService.GetAllAsync();
            ViewBag.IdCliente = new SelectList(clientes, "IdCliente", "Nombre");
            return View(model);
        }

        // POST: VentaController/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(VentaModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                var resultado = await _ventaService.UpdateAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }

        // GET: VentaController/Delete/5
        public async Task<ActionResult> Delete(int id)
        {
            var venta = await _ventaService.GetByIdAsync(id);
            var model = venta.ToModel();
            return View(model);
        }

        // POST: VentaController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Delete(VentaModel model)
        {
            try
            {
                await _ventaService.RemoveAsync(model.IdVenta);
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                ModelState.AddModelError("", "Ocurrió un error inesperado al intentar eliminar este registro.");
                return View(model);
            }
        }
    }
}
