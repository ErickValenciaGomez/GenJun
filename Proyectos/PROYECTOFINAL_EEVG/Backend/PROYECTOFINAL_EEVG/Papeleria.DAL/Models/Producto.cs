using System;
using System.Collections.Generic;

namespace Papeleria.DAL.Models;

public partial class Producto
{
    public int IdProducto { get; set; }

    public string Nombre { get; set; } = null!;

    public string? ImagenUrl { get; set; }

    public decimal Precio { get; set; }

    public string? Descripcion { get; set; }

    public int IdCategoria { get; set; }

    public virtual Categoria IdCategoriaNavigation { get; set; } = null!;

    public virtual ICollection<VentaProducto> VentaProducto { get; set; } = new List<VentaProducto>();
}
