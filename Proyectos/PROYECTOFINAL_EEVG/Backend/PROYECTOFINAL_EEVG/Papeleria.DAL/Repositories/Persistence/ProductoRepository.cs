using Microsoft.EntityFrameworkCore;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Persistence
{
    public class ProductoRepository : IProductoRepository
    {
        private readonly PapeleriaContext _context;
       public ProductoRepository(PapeleriaContext context) {
            _context = context;
       }

        public async Task<IEnumerable<Producto>> GetAllAsync()
        {
            return await _context.Producto.Include(producto => producto.IdCategoriaNavigation).ToListAsync();
        }

        public async Task<Producto?> GetByIdAsync(int idProducto)
        {
            return await _context.Producto
                .Include(p => p.IdCategoriaNavigation)
                .FirstOrDefaultAsync(p => p.IdProducto == idProducto);
        }

        public async Task<int> AddAsync(Producto producto)
        {
            await _context.Producto.AddAsync(producto);
            return await _context.SaveChangesAsync();
        }

        public async Task<int> UpdateAsync(Producto producto)
        {
            _context.Entry(producto).State = EntityState.Modified;
            return await _context.SaveChangesAsync();
        }

        public async Task<int> RemoveAsync(int idProducto)
        {
            var producto = await GetByIdAsync(idProducto);
            if (producto is null)
            {
                return 0;
            }
            _context.Producto.Remove(producto);
            return await _context.SaveChangesAsync();
        }
    }
}
