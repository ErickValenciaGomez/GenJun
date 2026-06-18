using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;
using P15R01_MVC_EEVG.Helpers;

namespace P15R01_MVC_EEVG.DTOS
{
    public class CamionDTO
    {
        public int IdCamion { get; set; }
        
        [Required]
        [Display(Name = "Matrícula")]
        public string Matricula { get; set; }
        
        [Required]
        [Display(Name = "Tipo de camión")]
        public string TipoCamion { get; set; }
        
        [Required]
        [YearRange(minimo: 1900, maximo: "actual", adicional: 1)]
        public int Modelo { get; set; }
        
        [Required]
        public string Marca { get; set; }
        public string Descripcion => $"{TipoCamion} {Marca} {Modelo} {Matricula}";

        [Required]
        [Range(0.01, int.MaxValue, ErrorMessage = "Este campo debe ser mayor o igual a 0")]
        public int Capacidad { get; set; }
        
        [Required]
        [Range(0, int.MaxValue, ErrorMessage = "Este campo no puede ser negativo")]
        public double Kilometraje { get; set; }
        
        [Required]
        public bool Disponibilidad { get; set; }
        
        [Required]
        [Display(Name = "URL de la foto")]
        public string UrlFoto { get; set; }
    }
}