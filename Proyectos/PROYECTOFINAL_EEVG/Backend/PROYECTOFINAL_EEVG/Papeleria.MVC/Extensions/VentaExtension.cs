using Papeleria.BLL.Domain;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Extensions
{
    public static class VentaExtension
    {
        public static VentaModel ToModel(this VentaDomain venta)
        {
            return new VentaModel
            {
                IdVenta = venta.IdVenta,
                FechaCreacion = venta.FechaCreacion,
                Total = venta.Total,
                FechaModificacion = venta.FechaModificacion,
                IdCliente = venta.IdCliente,
                IdVentaEstado = venta.IdVentaEstado,
                VentaEstado = venta.VentaEstado?.ToModel(),
                Productos = venta.Productos?.ToModelList()
            };
        }

        public static IEnumerable<VentaModel> ToModelList(this IEnumerable<VentaDomain> ventas)
        {
            return ventas.Select(venta => venta.ToModel());
        }

        public static VentaDomain ToDomain(this VentaModel venta)
        {
            return new VentaDomain
            {
                IdVenta = venta.IdVenta,
                FechaCreacion = venta.FechaCreacion,
                Total = venta.Total,
                FechaModificacion = venta.FechaModificacion,
                IdVentaEstado = venta.IdVentaEstado,
                IdCliente = venta.IdCliente
            };
        }

        public static IEnumerable<VentaDomain> ToDomainList(this IEnumerable<VentaModel> ventas)
        {
            return ventas.Select(venta => venta.ToDomain());
        }
    }
}
