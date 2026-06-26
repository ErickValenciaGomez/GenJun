using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Domain
{
    public class VentaDomain
    {
        public int IdVenta { get; set; }

        public DateTime FechaCreacion { get; set; }

        public decimal Total { get; set; }

        public DateTime? FechaModificacion { get; set; }

        public int IdVentaEstado { get; set; }
        public VentaEstadoDomain? VentaEstado { get; set; }
        public int IdCliente { get; set; }
        public IEnumerable<VentaProductoDomain>? Productos { get; set; }
    }
}
