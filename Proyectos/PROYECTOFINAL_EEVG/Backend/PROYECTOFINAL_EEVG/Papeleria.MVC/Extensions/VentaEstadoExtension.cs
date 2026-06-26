using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Extensions
{
    public static class VentaEstadoExtension
    {
        public static VentaEstadoModel ToModel(this VentaEstadoDomain ventaEstado)
        {
            return new VentaEstadoModel
            {
                IdVentaEstado = ventaEstado.IdVentaEstado,
                Nombre = ventaEstado.Nombre
            };
        }

        public static IEnumerable<VentaEstadoModel> ToDomainList(this IEnumerable<VentaEstadoDomain> ventaEstados)
        {
            return ventaEstados.Select(ventaEstado => ventaEstado.ToModel());
        }

        public static VentaEstadoDomain ToDomain(this VentaEstadoModel ventaEstado)
        {
            return new VentaEstadoDomain
            {
                IdVentaEstado = ventaEstado.IdVentaEstado,
                Nombre = ventaEstado.Nombre
            };
        }

        public static IEnumerable<VentaEstadoDomain> ToDomainList(this IEnumerable<VentaEstadoModel> ventaEstados)
        {
            return ventaEstados.Select(ventaEstado => ventaEstado.ToDomain());
        }
    }
}
