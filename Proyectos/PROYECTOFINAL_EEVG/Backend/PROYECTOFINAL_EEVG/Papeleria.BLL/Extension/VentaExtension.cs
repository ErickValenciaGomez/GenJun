using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Extension
{
    public static class VentaExtension
    {
        public static VentaDomain ToDomain(this Venta venta)
        {
            return new VentaDomain
            {
                IdVenta = venta.IdVenta,
                FechaCreacion = venta.FechaCreacion,
                Total = venta.Total,
                FechaModificacion = venta.FechaModificacion,
                IdCliente = venta.IdCliente,
                IdVentaEstado = venta.IdVentaEstado,
                VentaEstado = venta.IdVentaEstadoNavigation?.ToDomain(),
                Productos = venta.VentaProducto?.ToDomainList()
            };
        }

        public static IEnumerable<VentaDomain> ToDomainList(this IEnumerable<Venta> categorias)
        {
            return categorias.Select(venta => venta.ToDomain());
        }

        public static Venta ToEntity(this VentaDomain venta)
        {
            return new Venta
            {
                IdVenta = venta.IdVenta,
                FechaCreacion = venta.FechaCreacion,
                Total = venta.Total,
                FechaModificacion = venta.FechaModificacion,
                IdVentaEstado = venta.IdVentaEstado,
                IdCliente = venta.IdCliente
            };
        }

        public static IEnumerable<Venta> ToEntityList(this IEnumerable<VentaDomain> ventas)
        {
            return ventas.Select(venta => venta.ToEntity());
        }
    }
}
