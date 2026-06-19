using System.ComponentModel.DataAnnotations;
using System.Security.Cryptography.X509Certificates;

namespace P13R01_CMejorada_MVC_EEVG.Models
{
    public class CalculadoraModel
    {

        [Required(ErrorMessage = "Este campo es requerido")]
        [Range(0, Double.MaxValue, ErrorMessage = "Este campo debe ser mayor a 0")]
        public decimal? Precio { get; set; }

        [Required(ErrorMessage = "Este campo es requerido")]
        [Display(Name = "Tipo de precio")]
        public string? TipoPrecio { get; set; }

        
        [Required(ErrorMessage = "Este campo es requerido")]
        [Range(0, Double.MaxValue, ErrorMessage = "Este campo debe ser mayor a 0")]
        [Display(Name = "Tasa de IVA")]
        public decimal? TasaIVA { get; set; }
        
        public decimal? TasaIVADecimal => TasaIVA / 100;
        public string? Mensaje { get; set; }
        public decimal? Resultado { get; set; }


        public void Calcular()
        {
            switch (TipoPrecio)
            {
                case "PrecioBase":
                    Resultado = Precio + (Precio * TasaIVADecimal);
                    Mensaje = $"El precio con IVA del {TasaIVA}% es de:";
                    break;
                case "PrecioGravado":
                    Resultado = Precio / (1 + TasaIVADecimal);
                    Mensaje = $"El precio sin IVA del {TasaIVA}% es de:";
                    break;
                default:
                    Mensaje = "No se produjo ningún resultado";
                    Resultado = null;
                    break;
            }
        }

    }
}
