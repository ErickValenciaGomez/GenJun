using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Extension
{
    public static class ProductoExtension
    {
        public static ProductoDomain ToDomain(this Producto producto)
        {
            return new ProductoDomain
            {
                IdProducto = producto.IdProducto,
                Nombre = producto.Nombre,
                ImagenUrl = producto.ImagenUrl,
                Precio = producto.Precio,
                Descripcion = producto.Descripcion,
                IdCategoria = producto.IdCategoria,
                Categoria = producto.IdCategoriaNavigation.ToDomain()
            };
        }

        public static IEnumerable<ProductoDomain> ToDomainList(this IEnumerable<Producto> productos)
        {
            return productos.Select(producto => producto.ToDomain());
        }

        public static Producto ToEntity(this ProductoDomain producto)
        {
            return new Producto
            {
                IdProducto = producto.IdProducto,
                Nombre = producto.Nombre,
                ImagenUrl = producto.ImagenUrl,
                Precio = producto.Precio,
                Descripcion = producto.Descripcion,
                IdCategoria = producto.IdCategoria
            };
        }

        public static IEnumerable<Producto> ToEntityList(this IEnumerable<ProductoDomain> productos)
        {
            return productos.Select(producto => producto.ToEntity());
        }
    }
}
