using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Core
{
    public interface ICategoriaRepository
    {
        Task<IEnumerable<Categoria>> GetAllAsync();
        Task<Categoria?> GetByIdAsync(int idProducto);
        Task<int> AddAsync(Categoria producto);
        Task<int> UpdateAsync(Categoria producto);
        Task<int> RemoveAsync(int idCategoria);
    }
}
