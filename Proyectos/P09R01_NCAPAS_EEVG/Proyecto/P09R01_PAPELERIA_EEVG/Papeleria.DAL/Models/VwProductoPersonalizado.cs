using System;
using System.Collections.Generic;

namespace Papeleria.DAL.Models;

public partial class VwProductoPersonalizado
{
    public int IdVenta { get; set; }

    public DateTime FechaCreacion { get; set; }

    public decimal Total { get; set; }

    public DateTime FechaModificacion { get; set; }

    public int IdVentaEstado { get; set; }
}
