using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Core
{
    public interface ICategoriaRepository
    {
        Task<int> CountAsync();
        Task<IEnumerable<Categoria>> GetAllAsync();
        Task<IEnumerable<Categoria>> GetAllAsync(int page, int pageSize);
        Task<Categoria?> GetByIdAsync(int idCategoria);
        Task<int> AddAsync(Categoria categoria);
        Task<int> UpdateAsync(Categoria categoria);
        Task<int> RemoveAsync(int idCategoria);
    }
}
