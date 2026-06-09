using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Papeleria.Models;

namespace Papeleria.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProductosController : ControllerBase
    {
        List<Producto> productos = new List<Producto>()
        {
            new Producto() { Id = 1, Nombre = "Papel Bond Cuadro Grande 70x95 cm", Precio = 8.00M },
            new Producto() { Id = 2, Nombre = "Marcatextos Resaltador Azor Vision Plus", Precio = 24.00M },
            new Producto() { Id = 3, Nombre = "Sacapuntas Metálico MAE", Precio = 12.00M },
        };

        // GET: api/productos
        [HttpGet]
        public ActionResult<IEnumerable<Producto>> GetProductos()
        {
            return Ok(productos);
        }

        //GET: api/productos/1
        [HttpGet("{id}")]
        public ActionResult<Producto> GetPorId(int id)
        {
            var producto = productos.Find(p => p.Id == id);
            if(producto == null)
            {
                return NotFound();
            }
            return Ok(producto);
        }

        //POST: api/productos
        [HttpPost]
        public ActionResult Crear(Producto producto)
        {
            productos.Add(producto);
            return CreatedAtAction(
                nameof(GetPorId),
                new { Id = producto.Id }, producto
            );
        }

        // PUT: api/productos/5
        [HttpPut("{id}")]
        public IActionResult Actualizar(int id, Producto productoActualizado)
        {
            var producto = productos.Find(p => p.Id == id);
            if (producto == null)
                return NotFound();

            // Actualizar...
            producto.Nombre = productoActualizado.Nombre;
            producto.Precio = productoActualizado.Precio;

            return NoContent();
        }

        // DELETE: api/productos/5
        [HttpDelete("{id}")]
        public IActionResult Eliminar(int id) {
            var producto = productos.Find(p => p.Id == id);
            if (producto == null)
                return NotFound();
            productos.Remove(producto);
            return NoContent();
        }
    }
}
