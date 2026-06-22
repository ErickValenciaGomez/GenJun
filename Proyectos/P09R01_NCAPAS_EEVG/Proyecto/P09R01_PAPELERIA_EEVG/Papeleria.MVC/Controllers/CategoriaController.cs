using Microsoft.AspNetCore.Mvc;
using Papeleria.BLL.Services.Core;
using Papeleria.MVC.Extensions;

namespace Papeleria.MVC.Controllers
{
    public class CategoriaController : Controller
    {
        private readonly ICategoriaService _categoriaService;
        public CategoriaController(ICategoriaService categoriaService) {
            _categoriaService = categoriaService;
        }
        public async Task<IActionResult> Index()
        {
            var categorias = await _categoriaService.ListarAsync();
            return View(categorias.ToModelList());
        }
    }
}
