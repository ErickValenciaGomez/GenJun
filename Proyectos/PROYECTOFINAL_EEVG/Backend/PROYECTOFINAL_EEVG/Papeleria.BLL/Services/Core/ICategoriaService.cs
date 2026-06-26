using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Core
{
    public interface ICategoriaService
    {
        Task<int> CountAsync();
        Task<IEnumerable<CategoriaDomain>> GetAllAsync();
        Task<IEnumerable<CategoriaDomain>> GetAllAsync(int page, int pageSize);
        Task<CategoriaDomain> GetByIdAsync(int idCategoria);
        Task<int> AddAsync(CategoriaDomain categoria);
        Task<int> UpdateAsync(CategoriaDomain categoria);
        Task<int> RemoveAsync(int idCtegoria);
    }
}
