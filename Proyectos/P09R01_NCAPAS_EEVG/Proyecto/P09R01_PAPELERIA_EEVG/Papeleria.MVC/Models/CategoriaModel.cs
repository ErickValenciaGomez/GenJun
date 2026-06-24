using System.ComponentModel.DataAnnotations;

namespace Papeleria.MVC.Models
{
    public class CategoriaModel
    {
        public int IdCategoria { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        public string? Nombre { get; set; }
    }
}
