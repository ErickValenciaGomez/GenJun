using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Papeleria.BLL.Services.Core;
using Papeleria.BLL.Services.Persistence;
using Papeleria.MVC.Extensions;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Controllers
{
    public class CategoriaController : Controller
    {
        private readonly ICategoriaService _categoriaService;
        public CategoriaController(ICategoriaService categoriaService) {
            _categoriaService = categoriaService;
        }

        [HttpGet]
        public async Task<IActionResult> Index()
        {
            var categorias = await _categoriaService.GetAllAsync();
            return View(categorias.ToModelList());
        }

        [HttpGet]
        public async Task<IActionResult> Details (int id)
        {
            var categoria = await _categoriaService.GetByIdAsync(id);
            var model = categoria.ToModel();
            return View(model);
        }

        [HttpGet]
        public async Task<IActionResult> Create() {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(CategoriaModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                await _categoriaService.AddAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Ocurrió un error inesperado al intentar guardar los cambios.");
                return View(model);
            }
        }

        public async Task<IActionResult> Edit(int id)
        {
            var categoria = await _categoriaService.GetByIdAsync(id);
            var model = categoria.ToModel();
            return View(model);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(CategoriaModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                var resultado = await _categoriaService.UpdateAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }

        public async Task<ActionResult> Delete(int id)
        {
            var categoria = await _categoriaService.GetByIdAsync(id);
            var model = categoria.ToModel();
            return View(model);
        }

        // POST: ProductoController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Delete(CategoriaModel model)
        {
            try
            {
                await _categoriaService.RemoveAsync(model.IdCategoria);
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
