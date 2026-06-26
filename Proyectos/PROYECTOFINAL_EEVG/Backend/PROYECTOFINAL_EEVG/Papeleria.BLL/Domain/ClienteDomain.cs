using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Domain
{
    public class ClienteDomain
    {
        public int IdCliente { get; set; }

        public string Nombre { get; set; } = null!;

        public string? Telefono { get; set; }

        public string? Correo { get; set; }
    }
}
