using System.ComponentModel.DataAnnotations;

namespace Papeleria.MVC.Models
{
    public class CategoriaModel
    {
        [Required]
        public int IdCategoria { get; set; }
        
        [Required]
        public string? Nombre { get; set; }
    }
}
