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
        public CategoriaRepository(PapeleriaContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Categoria>> ListarAsync()
        {
            return await _context.Categoria.ToListAsync();
        }
    }
}
