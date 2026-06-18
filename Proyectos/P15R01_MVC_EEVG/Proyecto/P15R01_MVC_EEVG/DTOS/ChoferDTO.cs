using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace P15R01_MVC_EEVG.DTOS
{
    public class ChoferDTO
    {
        public int IdChofer { get; set; }
        
        [Required]
        public string Nombre { get; set; }
        
        [Required]
        [Display(Name = "Apellido paterno")]
        public string ApPaterno { get; set; }
        
        [Required]
        [Display(Name = "Apellido materno")]
        public string ApMaterno { get; set; }

        public string NombreCompleto => $"{Nombre} {ApPaterno} {ApMaterno}";
        
        [Required]
        [Display(Name = "Teléfono")]
        public string Telefono { get; set; }
        
        [Required]
        [Display(Name = "Fecha de nacimiento")]
        [DataType(DataType.Date)]
        [DisplayFormat(DataFormatString = "{0:yyyy-MM-dd}", ApplyFormatInEditMode = true)]
        public DateTime FechaNacimiento { get; set; }
        
        [Required]
        public string Licencia { get; set; }
        
        [Required]
        [Display(Name = "URL de la foto")]
        public string UrlFoto { get; set; }
        
        [Required]
        public bool Disponibilidad { get; set; }
    }
}