using Microsoft.AspNetCore.Mvc;
using Papeleria.BLL.Services.Core;
using Papeleria.BLL.Services.Persistence;
using Papeleria.MVC.Extensions;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Controllers
{
    public class ClienteController : Controller
    {
        private readonly IClienteService _clienteService;
        public ClienteController(IClienteService clienteService)
        {
            _clienteService = clienteService;
        }

        [HttpGet]
        public async Task<IActionResult> Index()
        {
            var clientes = await _clienteService.GetAllAsync();
            var models = clientes.ToModelList();
            return View(models);
        }

        [HttpGet]
        public async Task<IActionResult> Details(int id)
        {
            var cliente = await _clienteService.GetByIdAsync(id);
            var model = cliente.ToModel();
            return View(model);
        }

        [HttpGet]
        public async Task<IActionResult> Create()
        {
            return View();
        }

        [HttpPost]
        public async Task<IActionResult> Create(ClienteModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                await _clienteService.AddAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", $"Ocurrió un error: {ex.Message}");
                return View(model);
            }
        }

        [HttpGet]
        public async Task<IActionResult> Edit(int id)
        {
            var cliente = await _clienteService.GetByIdAsync(id);
            var model = cliente.ToModel();
            return View(model);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(ClienteModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                _ = await _clienteService.UpdateAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", $"Ocurrió un error: {ex.Message}");
                return View(model);
            }
        }

        [HttpGet]
        public async Task<ActionResult> Delete(int id)
        {
            var cliente = await _clienteService.GetByIdAsync(id);
            var model = cliente.ToModel();
            return View(model);
        }

        // POST: ProductoController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Delete(ClienteModel model)
        {
            try
            {
                await _clienteService.RemoveAsync(model.IdCliente);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", $"Ocurrió un error: {ex.Message}");
                return View(model);
            }
        }
    }
}
