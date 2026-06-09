using GenJunAPI.Models;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace GenJunAPI.Controllers
{
    [Route("api/[controller]")] // define la ruta base del controlador
    [ApiController] // Atributo que habilita características automáticas de API como validacion de modelos
    public class ProductosController : ControllerBase
    {
        // GET: api/productos
        [HttpGet] // atributo que indica que el método responde a solicitudes HTTP GET

        // tipo de retorno
        public ActionResult<IEnumerable<Producto>> GetProductos()
        {
            var productos = new List<Producto>
            {
                new Producto { Id = 1, Nombre = "Laptop", Precio = 15000.00M },
                new Producto { Id = 2, Nombre = "Mouse", Precio = 250.50M },
                new Producto { Id = 3, Nombre = "Teclado", Precio = 450.00M },
            };

            return Ok(productos); // devuelve la respuesta HTTP 200(Success) con los datos
        }

        //GET: api/productos/1
        [HttpGet("{id}")]
        public ActionResult<Producto> GetProducto(int id)
        {
            var producto = new Producto
            {
                Id = id,
                Nombre = "Producto" + id,
                Precio = 100.00M * id
            };

            return Ok(producto);
        }
    }
}
