using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Extension
{
    public static class ClienteExtension
    {
        public static ClienteDomain ToDomain(this Cliente cliente)
        {
            return new ClienteDomain
            {
                IdCliente = cliente.IdCliente,
                Nombre = cliente.Nombre,
                Telefono = cliente.Telefono,
                Correo = cliente.Correo
            };
        }

        public static IEnumerable<ClienteDomain> ToDomainList(this IEnumerable<Cliente> clientes)
        {
            return clientes.Select(cliente => cliente.ToDomain());
        }

        public static Cliente ToEntity(this ClienteDomain cliente)
        {
            return new Cliente
            {
                IdCliente = cliente.IdCliente,
                Nombre = cliente.Nombre,
                Telefono = cliente.Telefono,
                Correo = cliente.Correo
            };
        }

        public static IEnumerable<Cliente> ToEntityList(this IEnumerable<ClienteDomain> clientes)
        {
            return clientes.Select(cliente => cliente.ToEntity());
        }
    }
}
