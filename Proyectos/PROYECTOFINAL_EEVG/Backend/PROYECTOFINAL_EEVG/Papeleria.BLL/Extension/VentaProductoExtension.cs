using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Extension
{
    public static class VentaProductoExtension
    {
        public static VentaProductoDomain ToDomain(this VentaProducto ventaProducto)
        {
            return new VentaProductoDomain
            {
                IdVentaProducto = ventaProducto.IdVentaProducto,
                IdVenta = ventaProducto.IdVenta,
                IdProducto = ventaProducto.IdProducto,
                Cantidad = ventaProducto.Cantidad,
                PrecioUnitario = ventaProducto.PrecioUnitario,
                Total = ventaProducto.Total
            };
        }

        public static IEnumerable<VentaProductoDomain> ToDomainList(this IEnumerable<VentaProducto> ventaProductos)
        {
            return ventaProductos.Select(ventaProducto => ventaProducto.ToDomain());
        }

        public static VentaProducto ToEntity(this VentaProductoDomain ventaProducto)
        {
            return new VentaProducto
            {
                IdVentaProducto = ventaProducto.IdVentaProducto,
                IdVenta = ventaProducto.IdVenta,
                IdProducto = ventaProducto.IdProducto,
                Cantidad = ventaProducto.Cantidad,
                PrecioUnitario = ventaProducto.PrecioUnitario,
                Total = ventaProducto.Total
            };
        }

        public static IEnumerable<VentaProducto> ToEntityList(this IEnumerable<VentaProductoDomain> ventaProductos)
        {
            return ventaProductos.Select(ventaProducto => ventaProducto.ToEntity());
        }
    }
}
