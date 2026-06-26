using Microsoft.EntityFrameworkCore;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Persistence
{
    public class CategoriaRepository : ICategoriaRepository
    {
        private readonly PapeleriaContext _context;
        private readonly int pageSize = 10;
        public CategoriaRepository(PapeleriaContext context)
        {
            _context = context;
        }

        public async Task<int> CountAsync()
        {
            return await _context.Categoria.CountAsync();
        }

        public async Task<IEnumerable<Categoria>> GetAllAsync()
        {
            return await _context.Categoria.ToListAsync();
        }

        public async Task<IEnumerable<Categoria>> GetAllAsync(int page = 1, int pageSize = 10)
        {
            return await _context.Categoria
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();
        }

        public async Task<Categoria?> GetByIdAsync(int idCategoria)
        {
            return await _context.Categoria
                .FirstOrDefaultAsync(p => p.IdCategoria == idCategoria);
        }

        public async Task<int> AddAsync(Categoria categoria)
        {
            await _context.Categoria.AddAsync(categoria);
            return await _context.SaveChangesAsync();
        }

        public async Task<int> UpdateAsync(Categoria categoria)
        {
            _context.Entry(categoria).State = EntityState.Modified;
            return await _context.SaveChangesAsync();
        }

        public async Task<int> RemoveAsync(int idCategoria)
        {
            var categoria = await GetByIdAsync(idCategoria);
            if (categoria is null)
            {
                return 0;
            }
            _context.Categoria.Remove(categoria);
            return await _context.SaveChangesAsync();
        }
    }
}
