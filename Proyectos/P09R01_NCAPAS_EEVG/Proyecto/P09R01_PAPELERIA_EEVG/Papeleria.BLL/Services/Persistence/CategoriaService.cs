using Papeleria.BLL.Domain;
using Papeleria.BLL.Extension;
using Papeleria.BLL.Services.Core;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Persistence
{
    public class CategoriaService: ICategoriaService
    {
        private readonly ICategoriaRepository _categoriaRepository;
        public CategoriaService(ICategoriaRepository categoriaRepository) {
            _categoriaRepository = categoriaRepository;
        }

        public async Task<IEnumerable<CategoriaDomain>> ListarAsync()
        {
            var categorias = await _categoriaRepository.ListarAsync();
            return categorias.ToDomainList();
        }
    }
}
