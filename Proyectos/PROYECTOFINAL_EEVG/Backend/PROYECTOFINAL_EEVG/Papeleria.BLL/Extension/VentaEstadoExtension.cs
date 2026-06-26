using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Extension
{
    public static class VentaEstadoExtension
    {
        public static VentaEstadoDomain ToDomain(this VentaEstado ventaEstado)
        {
            return new VentaEstadoDomain
            {
                IdVentaEstado = ventaEstado.IdVentaEstado,
                Nombre = ventaEstado.Nombre
            };
        }

        public static IEnumerable<VentaEstadoDomain> ToDomainList (this IEnumerable<VentaEstado> ventaEstados)
        {
            return ventaEstados.Select(ventaEstado => ventaEstado.ToDomain());
        }

        public static VentaEstado ToEntity(this VentaEstadoDomain ventaEstado)
        {
            return new VentaEstado
            {
                IdVentaEstado = ventaEstado.IdVentaEstado,
                Nombre = ventaEstado.Nombre
            };
        }

        public static IEnumerable<VentaEstado> ToEntityList(this IEnumerable<VentaEstadoDomain> ventaEstados)
        {
            return ventaEstados.Select(ventaEstado => ventaEstado.ToEntity());
        }
    }
}
