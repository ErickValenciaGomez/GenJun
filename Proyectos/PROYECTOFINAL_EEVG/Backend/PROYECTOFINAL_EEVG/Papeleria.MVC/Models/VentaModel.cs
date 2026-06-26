using System.ComponentModel.DataAnnotations;

namespace Papeleria.MVC.Models
{
    public class VentaModel
    {
        public int IdVenta { get; set; }

        [Display(Name = "Fecha de creación")]
        public DateTime FechaCreacion { get; set; }

        public DateTime FechaCreacionLocal => FechaCreacion.ToLocalTime();
        
        [DataType(DataType.Currency)]
        [DisplayFormat(DataFormatString = "{0:C2}", ApplyFormatInEditMode = false)]
        public decimal Total { get; set; }

        [Display(Name = "Fecha de modificación")]
        public DateTime? FechaModificacion { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        [Display(Name = "Cliente")]
        public int IdCliente { get; set; }

        [Display(Name = "Estado de la venta")]
        public int IdVentaEstado { get; set; }

        public VentaEstadoModel? VentaEstado { get; set; } = null!;

        public IEnumerable<VentaProductoModel>? Productos { get; set; }
    }
}
