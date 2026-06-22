using Papeleria.BLL.Domain;
using Papeleria.BLL.Extension;
using Papeleria.BLL.Services.Core;
using Papeleria.DAL.Repositories.Core;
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

        public async Task<IEnumerable<ProductoDomain>> ListarAsync()
        {
            var productos = await _productoRepository.ObtenerTodoAsync();
            return productos.ToDomainList();
        }

        public async Task<ProductoDomain>   ObtenerPorIdAsync(int idProducto)
        {
            var producto = await _productoRepository.ObtenerPorId(idProducto);
            if (producto is null)
            {
                throw new KeyNotFoundException("No se encontró un producto con este id");
            }
            return producto.ToDomain();
        }

        public async Task<int> InsertarAsync(ProductoDomain producto)
        {
            var entity = producto.ToEntity();
            var filasAfectadas = await _productoRepository.InsertarAsync(entity);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo actualizar este producto");
            }
            return filasAfectadas;
        }

        public async Task<int> ActualizarAsync (ProductoDomain producto)
        {
            var entity = producto.ToEntity();
            return await _productoRepository.ActualizarAsync(entity);
        }

        public async Task<int> EliminarAsync(ProductoDomain producto)
        {
            var entity = producto.ToEntity();
            return await _productoRepository.EliminarAsync(entity);
        }
    }
}
