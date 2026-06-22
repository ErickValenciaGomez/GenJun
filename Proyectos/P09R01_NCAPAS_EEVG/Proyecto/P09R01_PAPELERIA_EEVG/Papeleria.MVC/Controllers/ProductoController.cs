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
        public async Task<ActionResult> Index()
        {
            var productos = await _productoService.ListarAsync();
            var models = productos.Select(producto => producto.ToModel());
            return View(models);
        }

        // GET: ProductoController/Details/5
        public async Task<ActionResult> Details(int id)
        {
            var producto = await _productoService.ObtenerPorIdAsync(id);
            var model = producto.ToModel();
            return View(producto);
        }

        // GET: ProductoController/Create
        public async Task<ActionResult> Create()
        {
            var categorias = await _categoriaService.ListarAsync();
            ViewBag.IdCategoria = new SelectList(categorias, "IdCategoria", "Nombre");
            return View();
        }

        // POST: ProductoController/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Create(ProductoModel producto)
        {
            try
            {
                if(!ModelState.IsValid)
                {
                    return View(producto);
                }
                var domain = producto.ToDomain();
                await _productoService.InsertarAsync(domain);
                return RedirectToAction(nameof(Index));
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", "Ocurrió un error inesperado al intentar guardar los cambios.");
                return View(producto);
            }
        }

        // GET: ProductoController/Edit/5
        public async Task<ActionResult> Edit(int id)
        {
            var producto = await _productoService.ObtenerPorIdAsync(id);
            var model = producto.ToModel();
            return View(model);
        }

        // POST: ProductoController/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit(int id, IFormCollection collection)
        {
            try
            {
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }

        // GET: ProductoController/Delete/5
        public ActionResult Delete(int id)
        {
            return View();
        }

        // POST: ProductoController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Delete(int id, IFormCollection collection)
        {
            try
            {
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }
    }
}
