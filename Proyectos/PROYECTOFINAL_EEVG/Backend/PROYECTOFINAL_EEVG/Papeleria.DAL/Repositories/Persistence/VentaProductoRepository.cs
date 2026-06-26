using Microsoft.EntityFrameworkCore;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Persistence
{
    public class VentaProductoRepository : IVentaProductoRepository
    {
        private readonly PapeleriaContext _context;
        public VentaProductoRepository(PapeleriaContext context)
        {
            _context = context;
        }

        public async Task<int> CountAsync()
        {
            return await _context.VentaProducto.CountAsync();
        }

        public async Task<IEnumerable<VentaProducto>> GetAllAsync()
        {
            return await _context.VentaProducto.ToListAsync();
        }

        public async Task<IEnumerable<VentaProducto>> GetAllAsync(int page = 1, int pageSize = 10)
        {
            return await _context.VentaProducto
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();
        }

        public async Task<VentaProducto?> GetByIdAsync(int idVentaProducto)
        {
            return await _context.VentaProducto
                .FirstOrDefaultAsync(p => p.IdVentaProducto == idVentaProducto);
        }

        public async Task<int> AddAsync(VentaProducto ventaProducto)
        {
            await _context.VentaProducto.AddAsync(ventaProducto);
            return await _context.SaveChangesAsync();
        }

        public async Task<int> UpdateAsync(VentaProducto ventaProducto)
        {
            _context.Entry(ventaProducto).State = EntityState.Modified;
            return await _context.SaveChangesAsync();
        }

        public async Task<int> RemoveAsync(int idVentaProducto)
        {
            var ventaProducto = await GetByIdAsync(idVentaProducto);
            if (ventaProducto is null)
            {
                return 0;
            }
            _context.VentaProducto.Remove(ventaProducto);
            return await _context.SaveChangesAsync();
        }
    }
}
