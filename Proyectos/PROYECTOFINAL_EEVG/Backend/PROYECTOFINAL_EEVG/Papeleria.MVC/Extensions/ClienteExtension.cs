using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Extensions
{
    public static class ClienteExtension
    {
        public static ClienteModel ToModel(this ClienteDomain cliente)
        {
            return new ClienteModel
            {
                IdCliente = cliente.IdCliente,
                Nombre = cliente.Nombre,
                Telefono = cliente.Telefono,
                Correo = cliente.Correo
            };
        }

        public static IEnumerable<ClienteModel> ToModelList(this IEnumerable<ClienteDomain> clientes)
        {
            return clientes.Select(cliente => cliente.ToModel());
        }

        public static ClienteDomain ToDomain(this ClienteModel cliente)
        {
            return new ClienteDomain
            {
                IdCliente = cliente.IdCliente,
                Nombre = cliente.Nombre,
                Telefono = cliente.Telefono,
                Correo = cliente.Correo
            };
        }

        public static IEnumerable<ClienteDomain> ToEntityList(this IEnumerable<ClienteModel> clientes)
        {
            return clientes.Select(cliente => cliente.ToDomain());
        }
    }
}
