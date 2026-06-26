using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Domain
{
    public class VentaProductoDomain
    {
        public int IdVentaProducto { get; set; }

        public int IdVenta { get; set; }

        public int IdProducto { get; set; }

        public decimal Cantidad { get; set; }

        public decimal PrecioUnitario { get; set; }

        public decimal Total { get; set; }
    }
}
