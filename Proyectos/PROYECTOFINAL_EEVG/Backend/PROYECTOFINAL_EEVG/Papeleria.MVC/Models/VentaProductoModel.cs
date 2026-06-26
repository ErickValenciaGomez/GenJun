using Papeleria.DAL.Models;
using System.ComponentModel.DataAnnotations;

namespace Papeleria.MVC.Models
{
    public class VentaProductoModel
    {
        public int IdVentaProducto { get; set; }

        [Required(ErrorMessage = "El campo es requerido")]
        public int IdVenta { get; set; }


        [Required(ErrorMessage = "El campo es requerido")]
        public int IdProducto { get; set; }

        [Required(ErrorMessage = "El campo es requerido")]
        public decimal Cantidad { get; set; }

        [Required(ErrorMessage = "El campo es requerido")]
        public decimal PrecioUnitario { get; set; }

        [Required(ErrorMessage = "El campo es requerido")]
        public decimal Total { get; set; }
    }
}
