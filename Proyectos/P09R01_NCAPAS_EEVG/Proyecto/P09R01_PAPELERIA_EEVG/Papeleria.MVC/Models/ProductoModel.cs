using System.ComponentModel.DataAnnotations;

namespace Papeleria.MVC.Models
{
    public class ProductoModel
    {
        public int IdProducto { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        public string Nombre { get; set; } = null!;

        [Required(ErrorMessage = "Este campo es requerido")]
        [Display(Name = "URL de la imagen")]
        public string? ImagenUrl { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        [Range(0, double.MaxValue, ErrorMessage = "El campo debe ser mayor a 0")]
        public decimal Precio { get; set; }

        public string? Descripcion { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        [Display(Name = "Categoría")]
        public int IdCategoria { get; set; }

        public CategoriaModel? Categoria { get; set; }
    }
}
