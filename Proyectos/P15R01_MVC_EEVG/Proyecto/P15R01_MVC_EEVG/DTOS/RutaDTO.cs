using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace P15R01_MVC_EEVG.DTOS
{
    public class RutaDTO
    {
        public int IdRuta { get; set; }
        
        [Required]
        [Display(Name = "Chofer")]
        public int IdChofer { get; set; }

        public ChoferDTO Chofer { get; set; }

        [Required]
        [Display(Name = "Camión")]
        public int IdCamion { get; set; }

        public CamionDTO Camion { get; set; }
        
        [Required]
        public string Origen { get; set; }
        
        [Required]
        public string Destino { get; set; }
        
        [Required]
        [Display(Name = "Fecha de salida")]
        [DataType(DataType.DateTime)]
        [DisplayFormat(DataFormatString = "{0:yyyy-MM-dd HH:mm}", ApplyFormatInEditMode = true)]
        public DateTime FechaSalida { get; set; }
        
        [Required]
        [Display(Name = "Fecha de llegada")]
        [DataType(DataType.DateTime)]
        [DisplayFormat(DataFormatString = "{0:yyyy-MM-dd HH:mm}", ApplyFormatInEditMode = true)]
        public DateTime FechaLlegada { get; set; }
        
        [Required]
        [Display(Name = "A tiempo")]
        public bool ATiempo { get; set; }
        
        [Required]
        public double Distancia { get; set; }

        public DateTime FechaRegistro => DateTime.Now;
    }
}