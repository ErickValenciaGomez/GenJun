using Microsoft.EntityFrameworkCore;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Persistence
{
    public class ClienteRepository : IClienteRepository
    {
        private readonly PapeleriaContext _context;
        public ClienteRepository(PapeleriaContext context)
        {
            _context = context;
        }

        public async Task<int> CountAsync()
        {
            return await _context.Cliente.CountAsync();
        }

        public async Task<IEnumerable<Cliente>> GetAllAsync()
        {
            return await _context.Cliente.ToListAsync();
        }

        public async Task<IEnumerable<Cliente>> GetAllAsync(int page = 1, int pageSize = 10)
        {
            return await _context.Cliente
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();
        }

        public async Task<Cliente?> GetByIdAsync(int idCliente)
        {
            return await _context.Cliente
                .FirstOrDefaultAsync(p => p.IdCliente == idCliente);
        }

        public async Task<int> AddAsync(Cliente cliente)
        {
            await _context.Cliente.AddAsync(cliente);
            return await _context.SaveChangesAsync();
        }

        public async Task<int> UpdateAsync(Cliente cliente)
        {
            _context.Entry(cliente).State = EntityState.Modified;
            return await _context.SaveChangesAsync();
        }

        public async Task<int> RemoveAsync(int idCliente)
        {
            var cliente = await GetByIdAsync(idCliente);
            if (cliente is null)
            {
                return 0;
            }
            _context.Cliente.Remove(cliente);
            return await _context.SaveChangesAsync();
        }
    }
}
