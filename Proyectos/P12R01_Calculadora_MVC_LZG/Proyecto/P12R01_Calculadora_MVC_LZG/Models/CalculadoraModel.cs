using System.ComponentModel.DataAnnotations;
using System.Globalization;

namespace P12R01_Calculadora_MVC_LZG.Models
{
    public class CalculadoraModel
    {
        [Required(ErrorMessage = "El primer número es requerido")]
        [Display(Name = "Primer Número")]
        public double Numero1 { get; set; }

        [Required(ErrorMessage = "El segundo número es requerido")]
        [Display(Name = "Segundo Número")]
        public double Numero2 { get; set; }

        public string Operacion { get; set; } 
        
        public double? Resultado { get; set; }

        public void Calcular ()
        {
            switch (Operacion)
            {
                case "sumar":
                    Resultado = Numero1 + Numero2;
                    break;

                case "restar":
                    Resultado = Numero1 - Numero2;
                    break;

                case "multiplicar":
                    Resultado = Numero1 * Numero2;
                    break;

                case "dividir":
                    if (Numero2 != 0)
                        Resultado = Numero1 / Numero2;
                    else
                        Resultado = null; // Division por cero
                    break;
                default:
                    Resultado = null;
                    break;
            }
        }
    }
}
