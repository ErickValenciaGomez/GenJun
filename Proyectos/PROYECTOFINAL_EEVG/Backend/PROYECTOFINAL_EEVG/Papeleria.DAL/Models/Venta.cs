using System;
using System.Collections.Generic;

namespace Papeleria.DAL.Models;

public partial class Venta
{
    public int IdVenta { get; set; }

    public DateTime FechaCreacion { get; set; }

    public decimal Total { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int IdVentaEstado { get; set; }

    public int IdCliente { get; set; }

    public virtual Cliente IdClienteNavigation { get; set; } = null!;

    public virtual VentaEstado IdVentaEstadoNavigation { get; set; } = null!;

    public virtual ICollection<VentaProducto> VentaProducto { get; set; } = new List<VentaProducto>();
}
