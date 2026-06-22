using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Extension
{
    public static class CategoriaExtension
    {
        public static CategoriaDomain ToDomain(this Categoria categoria)
        {
            return new CategoriaDomain
            {
                IdCategoria = categoria.IdCategoria,
                Nombre = categoria.Nombre
            };
        }

        public static IEnumerable<CategoriaDomain> ToDomainList(this IEnumerable<Categoria> categorias)
        {
            return categorias.Select(categoria => categoria.ToDomain());
        }

        public static Categoria ToEntity(this CategoriaDomain categoria)
        {
            return new Categoria
            {
                IdCategoria = categoria.IdCategoria,
                Nombre = categoria.Nombre
            };
        }

        public static IEnumerable<Categoria> ToEntityList(this IEnumerable<CategoriaDomain> categorias)
        {
            return categorias.Select(categoria => categoria.ToEntity());
        }
    }
}
