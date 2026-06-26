using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Papeleria.BLL.Services.Core;
using Papeleria.MVC.Extensions;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Controllers
{
    public class ProductoController : Controller
    {
        private readonly IProductoService _productoService;
        private readonly ICategoriaService _categoriaService;
        public ProductoController(IProductoService productoService, ICategoriaService categoriaService) {
            _productoService = productoService;
            _categoriaService = categoriaService;
        } 
        // GET: ProductoController
        public async Task<IActionResult> Index()
        {
            var productos = await _productoService.GetAllAsync();
            var models = productos.ToModelList();
            return View(models);
        }

        // GET: ProductoController/Details/5
        public async Task<IActionResult> Details(int id)
        {
            var producto = await _productoService.GetByIdAsync(id);
            var model = producto.ToModel();
            return View(model);
        }

        // GET: ProductoController/Create
        public async Task<IActionResult> Create()
        {
            var categorias = await _categoriaService.GetAllAsync();
            ViewBag.IdCategoria = new SelectList(categorias, "IdCategoria", "Nombre");
            return View();
        }

        // POST: ProductoController/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Create(ProductoModel model)
        {
            try
            {
                if(!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                await _productoService.AddAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                var categorias = await _categoriaService.GetAllAsync();
                ViewBag.IdCategoria = new SelectList(categorias, "IdCategoria", "Nombre");
                ModelState.AddModelError("", $"Ocurrió un error inesperado al intentar guardar los cambios {ex.Message}" );
                return View(model);
            }
        }

        // GET: ProductoController/Edit/5
        public async Task<IActionResult> Edit(int id)
        {
            var producto = await _productoService.GetByIdAsync(id);
            var model = producto.ToModel();
            var categorias = await _categoriaService.GetAllAsync();
            ViewBag.IdCategoria = new SelectList(categorias, "IdCategoria", "Nombre");
            return View(model);
        }

        // POST: ProductoController/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(ProductoModel model)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }
                var domain = model.ToDomain();
                var resultado = await _productoService.UpdateAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }

        // GET: ProductoController/Delete/5
        public async Task<ActionResult> Delete(int id)
        {
            var producto = await _productoService.GetByIdAsync(id);
            var model = producto.ToModel();
            return View(model);
        }

        // POST: ProductoController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Delete(ProductoModel model)
        {
            try
            {
                await _productoService.RemoveAsync(model.IdProducto);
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
