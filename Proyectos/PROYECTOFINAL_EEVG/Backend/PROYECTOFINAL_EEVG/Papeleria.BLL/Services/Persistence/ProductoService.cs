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
    public class ProductoService : IProductoService
    {
        private readonly IProductoRepository _productoRepository;
        public ProductoService(IProductoRepository productoRepository)
        {
            _productoRepository = productoRepository;
        }

        public async Task<int> CountAsync()
        {
            return await _productoRepository.CountAsync();
        }

        public async Task<IEnumerable<ProductoDomain>> GetAllAsync()
        {
            var productos = await _productoRepository.GetAllAsync();
            return productos.ToDomainList();
        }
        public async Task<IEnumerable<ProductoDomain>> GetAllAsync(int page = 1)
        {
            var productos = await _productoRepository.GetAllAsync(page);
            return productos.ToDomainList();
        }

        public async Task<ProductoDomain> GetByIdAsync(int idProducto)
        {
            var producto = await _productoRepository.GetByIdAsync(idProducto);
            if (producto is null)
            {
                throw new KeyNotFoundException("No se encontró un producto con este id");
            }
            return producto.ToDomain();
        }

        public async Task<int> AddAsync(ProductoDomain producto)
        {
            var entity = producto.ToEntity();
            var filasAfectadas = await _productoRepository.AddAsync(entity);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo insertar este producto");
            }
            producto.IdProducto = entity.IdProducto;
            return filasAfectadas;
        }

        public async Task<int> UpdateAsync(ProductoDomain producto)
        {
            var entity = producto.ToEntity();
            return await _productoRepository.UpdateAsync(entity);
        }

        public async Task<int> RemoveAsync(int idProducto)
        {
            var filasAfectadas = await _productoRepository.RemoveAsync(idProducto);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo eliminar este producto");
            }
            return filasAfectadas;
        }
    }
}
