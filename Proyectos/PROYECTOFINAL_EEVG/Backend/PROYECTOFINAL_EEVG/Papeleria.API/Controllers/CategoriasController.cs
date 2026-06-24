using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Papeleria.BLL.Services.Core;

namespace Papeleria.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CategoriasController : ControllerBase
    {
        public ICategoriaService _categoriaService;
        public CategoriasController(ICategoriaService categoriaService) {
            _categoriaService = categoriaService;
        }

        [HttpGet]
        public async Task<IActionResult> Get()
        {
            var categorias = await _categoriaService.GetAllAsync();
            return Ok(categorias);
        }
    }
}
