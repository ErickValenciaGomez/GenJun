using Papeleria.BLL.Domain;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Extensions
{
    public static class ProductoExtension
    {
        public static ProductoModel ToModel(this ProductoDomain producto)
        {
            return new ProductoModel
            {
                IdProducto = producto.IdProducto,
                Nombre = producto.Nombre,
                ImagenUrl = producto.ImagenUrl,
                Precio = producto.Precio,
                Descripcion = producto.Descripcion,
                IdCategoria = producto.IdCategoria,
                Categoria = producto.Categoria?.ToModel()
            };
        }

        public static IEnumerable<ProductoModel> ToModelList(this IEnumerable<ProductoDomain> productos)
        {
            return productos.Select(producto => producto.ToModel());
        }

        public static ProductoDomain ToDomain(this ProductoModel producto)
        {
            return new ProductoDomain
            {
                IdProducto = producto.IdProducto,
                Nombre = producto.Nombre,
                ImagenUrl = producto.ImagenUrl,
                Precio = producto.Precio,
                Descripcion = producto.Descripcion,
                IdCategoria = producto.IdCategoria
            };
        }

        public static IEnumerable<ProductoDomain> ToDomainList(this IEnumerable<ProductoModel> productos)
        {
            return productos.Select(producto => producto.ToDomain());
        }
    }
}
