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

        public async Task<IEnumerable<Producto>> ObtenerTodoAsync()
        {
            return await _context.Producto.Include(producto => producto.IdCategoriaNavigation).ToListAsync();
        }

        public async Task<Producto?> ObtenerPorId(int idProducto)
        {
            return await _context.Producto.FindAsync(idProducto);
        }

        public async Task<int> InsertarAsync(Producto producto)
        {
            await _context.Producto.AddAsync(producto);
            return await _context.SaveChangesAsync();
        }

        public async Task<int> ActualizarAsync(Producto producto)
        {
            _context.Entry(producto).State = EntityState.Modified;
            return await _context.SaveChangesAsync();
        }

        public async Task<int> EliminarAsync(Producto producto)
        {
            _context.Producto.Remove(producto);
            return await _context.SaveChangesAsync();
        }
    }
}
