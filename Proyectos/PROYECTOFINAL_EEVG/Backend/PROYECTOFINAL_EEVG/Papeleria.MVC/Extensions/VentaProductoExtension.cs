using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Extensions
{
    public static class VentaProductoExtension
    {
        public static VentaProductoModel ToModel(this VentaProductoDomain ventaProducto)
        {
            return new VentaProductoModel
            {
                IdVentaProducto = ventaProducto.IdVentaProducto,
                IdVenta = ventaProducto.IdVenta,
                IdProducto = ventaProducto.IdProducto,
                Cantidad = ventaProducto.Cantidad,
                PrecioUnitario = ventaProducto.PrecioUnitario,
                Total = ventaProducto.Total
            };
        }

        public static IEnumerable<VentaProductoModel> ToModelList(this IEnumerable<VentaProductoDomain> ventaProductos)
        {
            return ventaProductos.Select(ventaProducto => ventaProducto.ToModel());
        }

        public static VentaProductoDomain ToDomain(this VentaProductoModel ventaProducto)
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

        public static IEnumerable<VentaProductoDomain> ToDomainList(this IEnumerable<VentaProductoModel> ventaProductos)
        {
            return ventaProductos.Select(ventaProducto => ventaProducto.ToDomain());
        }
    }
}
