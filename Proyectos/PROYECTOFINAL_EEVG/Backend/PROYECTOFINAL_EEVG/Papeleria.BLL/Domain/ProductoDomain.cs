using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Domain
{
    public class ProductoDomain
    {
        public int IdProducto { get; set; }

        public string Nombre { get; set; } = null!;

        public string? ImagenUrl { get; set; }

        public decimal Precio { get; set; }

        public string? Descripcion { get; set; }

        public int IdCategoria { get; set; }
        public CategoriaDomain? Categoria { get; set; }

    }
}
