using Papeleria.BLL.Domain;
using Papeleria.BLL.Extension;
using Papeleria.BLL.Services.Core;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Persistence
{
    public class VentaProductoService : IVentaProductoService
    {
        private readonly IVentaProductoRepository _ventaProductoRepository;
        public VentaProductoService(IVentaProductoRepository ventaProductoRepository)
        {
            _ventaProductoRepository = ventaProductoRepository;
        }

        public async Task<int> CountAsync()
        {
            return await _ventaProductoRepository.CountAsync();
        }

        public async Task<IEnumerable<VentaProductoDomain>> GetAllAsync()
        {
            var ventaProductos = await _ventaProductoRepository.GetAllAsync();
            return ventaProductos.ToDomainList();
        }
        public async Task<IEnumerable<VentaProductoDomain>> GetAllAsync(int page = 1, int pageSize = 10)
        {
            var ventaProductos = await _ventaProductoRepository.GetAllAsync(page, pageSize);
            return ventaProductos.ToDomainList();
        }
        public async Task<VentaProductoDomain> GetByIdAsync(int idCategoria)
        {
            var ventaProducto = await _ventaProductoRepository.GetByIdAsync(idCategoria);
            if (ventaProducto is null)
            {
                throw new KeyNotFoundException("No se encontró un producto con este id");
            }
            return ventaProducto.ToDomain();
        }

        public async Task<int> AddAsync(VentaProductoDomain ventaProducto)
        {
            var entity = ventaProducto.ToEntity();
            var filasAfectadas = await _ventaProductoRepository.AddAsync(entity);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo insertar este producto");
            }
            ventaProducto.IdVentaProducto = entity.IdVentaProducto;
            return filasAfectadas;
        }

        public async Task<int> UpdateAsync(VentaProductoDomain ventaProducto)
        {
            var entity = ventaProducto.ToEntity();
            return await _ventaProductoRepository.UpdateAsync(entity);
        }

        public async Task<int> RemoveAsync(int idVentaProducto)
        {
            var filasAfectadas = await _ventaProductoRepository.RemoveAsync(idVentaProducto);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo eliminar este producto");
            }
            return filasAfectadas;
        }
    }
}
