using Papeleria.BLL.Domain;
using Papeleria.BLL.Extension;
using Papeleria.BLL.Services.Core;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using Papeleria.DAL.Repositories.Persistence;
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

        public async Task<int> CountAsync()
        {
            return await _categoriaRepository.CountAsync();
        }

        public async Task<IEnumerable<CategoriaDomain>> GetAllAsync()
        {
            var categorias = await _categoriaRepository.GetAllAsync();
            return categorias.ToDomainList();
        }
        public async Task<IEnumerable<CategoriaDomain>> GetAllAsync(int page = 1, int pageSize = 10)
        {
            var categorias = await _categoriaRepository.GetAllAsync(page, pageSize);
            return categorias.ToDomainList();
        }
        public async Task<CategoriaDomain> GetByIdAsync(int idCategoria)
        {
            var categoria = await _categoriaRepository.GetByIdAsync(idCategoria);
            if (categoria is null)
            {
                throw new KeyNotFoundException("No se encontró un producto con este id");
            }
            return categoria.ToDomain();
        }

        public async Task<int> AddAsync(CategoriaDomain categoria)
        {
            var entity = categoria.ToEntity();
            var filasAfectadas = await _categoriaRepository.AddAsync(entity);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo insertar este producto");
            }
            categoria.IdCategoria = entity.IdCategoria;
            return filasAfectadas;
        }

        public async Task<int> UpdateAsync(CategoriaDomain categoria)
        {
            var entity = categoria.ToEntity();
            return await _categoriaRepository.UpdateAsync(entity);
        }

        public async Task<int> RemoveAsync(int idCategoria)
        {
            var filasAfectadas = await _categoriaRepository.RemoveAsync(idCategoria);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo eliminar este producto");
            }
            return filasAfectadas;
        }
    }
}
