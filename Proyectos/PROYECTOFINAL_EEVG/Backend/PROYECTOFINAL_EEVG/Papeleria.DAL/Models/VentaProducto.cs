using System;
using System.Collections.Generic;

namespace Papeleria.DAL.Models;

public partial class VentaProducto
{
    public int IdVentaProducto { get; set; }

    public int IdVenta { get; set; }

    public int IdProducto { get; set; }

    public decimal Cantidad { get; set; }

    public decimal PrecioUnitario { get; set; }

    public decimal Total { get; set; }

    public virtual Producto IdProductoNavigation { get; set; } = null!;

    public virtual Venta IdVentaNavigation { get; set; } = null!;
}
