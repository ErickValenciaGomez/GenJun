using Microsoft.EntityFrameworkCore;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Persistence
{
    public class VentaRepository : IVentaRepository
    {
        private readonly PapeleriaContext _context;
        private readonly int pageSize = 10;
        public VentaRepository(PapeleriaContext context)
        {
            _context = context;
        }

        public async Task<int> CountAsync()
        {
            return await _context.Venta.CountAsync();
        }

        public async Task<IEnumerable<Venta>> GetAllAsync()
        {
            return await _context.Venta.ToListAsync();
        }
        public async Task<IEnumerable<Venta>> GetAllAsync(int page = 1)
        {
            return await _context.Venta
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();
        }

        public async Task<Venta?> GetByIdAsync(int idVenta)
        {
            return await _context.Venta
                .Include(venta => venta.VentaProducto)
                .Include(venta => venta.IdVentaEstadoNavigation)
                .FirstOrDefaultAsync(p => p.IdVenta == idVenta);
        }

        public async Task<int> AddAsync(Venta venta)
        {
            _context.Entry(venta).Property(p => p.FechaModificacion).IsModified = false;
            await _context.Venta.AddAsync(venta);
            return await _context.SaveChangesAsync();
        }

        public async Task<int> UpdateAsync(Venta venta)
        {
            _context.Entry(venta).State = EntityState.Modified;
            return await _context.SaveChangesAsync();
        }

        public async Task<int> RemoveAsync(int idVenta)
        {
            var venta = await GetByIdAsync(idVenta);
            if (venta is null)
            {
                return 0;
            }
            _context.Venta.Remove(venta);
            return await _context.SaveChangesAsync();
        }
    }
}
