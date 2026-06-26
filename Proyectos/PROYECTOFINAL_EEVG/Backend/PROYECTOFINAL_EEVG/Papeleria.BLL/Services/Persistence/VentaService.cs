using Microsoft.EntityFrameworkCore;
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
    public class VentaService : IVentaService
    {
        private readonly IVentaRepository _ventaRepository;
        public VentaService(IVentaRepository ventaRepository)
        {
            _ventaRepository = ventaRepository;
        }

        public async Task<int> CountAsync()
        {
            return await _ventaRepository.CountAsync();
        }

        public async Task<IEnumerable<VentaDomain>> GetAllAsync()
        {
            var ventas = await _ventaRepository.GetAllAsync();
            return ventas.ToDomainList();
        }
        public async Task<IEnumerable<VentaDomain>> GetAllAsync(int page = 1)
        {
            var ventas = await _ventaRepository.GetAllAsync(page);
            return ventas.ToDomainList();
        }
        public async Task<VentaDomain> GetByIdAsync(int idVenta)
        {
            var venta = await _ventaRepository.GetByIdAsync(idVenta);
            if (venta is null)
            {
                throw new KeyNotFoundException("No se encontró un producto con este id");
            }
            return venta.ToDomain();
        }

        public async Task<int> AddAsync(VentaDomain venta)
        {
            var entity = venta.ToEntity();
            var filasAfectadas = await _ventaRepository.AddAsync(entity);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo insertar este producto");
            }
            venta.IdVenta = entity.IdVenta;
            return filasAfectadas;
        }

        public async Task<int> UpdateAsync(VentaDomain venta)
        {
            var entity = venta.ToEntity();
            entity.FechaModificacion = DateTime.UtcNow;
            return await _ventaRepository.UpdateAsync(entity);
        }

        public async Task<int> RemoveAsync(int idVenta)
        {
            var filasAfectadas = await _ventaRepository.RemoveAsync(idVenta);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo eliminar este producto");
            }
            return filasAfectadas;
        }
    }
}
