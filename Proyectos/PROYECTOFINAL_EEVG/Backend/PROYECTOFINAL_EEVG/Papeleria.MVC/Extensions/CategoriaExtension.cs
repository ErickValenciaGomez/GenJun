using Papeleria.BLL.Domain;
using Papeleria.MVC.Models;

namespace Papeleria.MVC.Extensions
{
    public static class CategoriaExtension
    {
        public static CategoriaModel ToModel(this CategoriaDomain categoria)
        {
            return new CategoriaModel
            {
                IdCategoria = categoria.IdCategoria,
                Nombre = categoria.Nombre
            };
        }

        public static IEnumerable<CategoriaModel> ToModelList(this IEnumerable<CategoriaDomain> categorias)
        {
            return categorias.Select(categoria => categoria.ToModel());
        }

        public static CategoriaDomain ToDomain(this CategoriaModel categoria)
        {
            return new CategoriaDomain
            {
                IdCategoria = categoria.IdCategoria,
                Nombre = categoria.Nombre
            };
        }

        public static IEnumerable<CategoriaDomain> ToDomainList(this IEnumerable<CategoriaModel> categorias)
        {
            return categorias.Select(categoria => categoria.ToDomain());
        }
    }
}
