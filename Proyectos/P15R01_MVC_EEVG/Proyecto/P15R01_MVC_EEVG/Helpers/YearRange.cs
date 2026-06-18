using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;
using System.Web.Mvc; // <-- NUEVO: Necesario para IClientValidatable y las reglas de cliente

namespace P15R01_MVC_EEVG.Helpers
{
    [AttributeUsage(AttributeTargets.Property)]
    // NUEVO: Agregamos la interfaz IClientValidatable
    public class YearRange : ValidationAttribute, IClientValidatable
    {
        private readonly int _min;
        private int _max;

        public YearRange(int minimo, object maximo, int adicional = 0)
            : base("El campo {0} debe estar entre {1} y {2}")
        {
            _min = minimo;

            if (maximo is string str && str.ToLower() == "actual")
            {
                _max = DateTime.Now.Year;
            }
            else
            {
                _max = Convert.ToInt32(maximo);
            }

            _max += adicional;
        }

        public override string FormatErrorMessage(string name)
        {
            // ErrorMessageString toma automáticamente tu mensaje personalizado si existe,
            // o el mensaje por defecto que pasamos en :base(...) si no pusiste ninguno.
            return string.Format(ErrorMessageString, name, _min, _max);
        }

        protected override ValidationResult IsValid(object value, ValidationContext validationContext)
        {
            if (value != null)
            {
                int valorEvaluar = (int)value;

                if (valorEvaluar < _min || valorEvaluar > _max)
                {
                    return new ValidationResult(FormatErrorMessage(validationContext.DisplayName));
                }
            }
            return ValidationResult.Success;
        }

        // Esto le dice a Razor cómo generar el HTML que jQuery ya entiende
        public IEnumerable<ModelClientValidationRule> GetClientValidationRules(ModelMetadata metadata, ControllerContext context)
        {
            string mensajeError = FormatErrorMessage(metadata.DisplayName ?? metadata.PropertyName);

            var reglaRangoNativa = new ModelClientValidationRangeRule(mensajeError, _min, _max);
            yield return reglaRangoNativa;
        }
    }
}