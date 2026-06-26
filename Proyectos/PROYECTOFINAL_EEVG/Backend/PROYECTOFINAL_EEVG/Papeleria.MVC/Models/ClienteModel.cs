using System.ComponentModel.DataAnnotations;

namespace Papeleria.MVC.Models
{
    public class ClienteModel
    {
        public int IdCliente { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        [Display(Name = "Nombre completo")]
        [StringLength(100, MinimumLength = 1, ErrorMessage = "El nombre debe tener entre 1 y 50 caracteres")]
        public string Nombre { get; set; } = null!;

        [Display(Name = "Teléfono de contacto")]
        [DataType(DataType.PhoneNumber)]
        [Phone(ErrorMessage = "El formato del teléfono no es válido.")]
        public string? Telefono { get; set; }

        [Display(Name = "Correo electrónico")]
        [EmailAddress(ErrorMessage = "El formato del correo no es válidos")]
        public string? Correo { get; set; }
    }
}
