using System;
using System.Collections.Generic;

namespace Papeleria.DAL.Models;

public partial class VentaEstado
{
    public int IdVentaEstado { get; set; }

    public string Nombre { get; set; } = null!;

    public virtual ICollection<Venta> Venta { get; set; } = new List<Venta>();
}
