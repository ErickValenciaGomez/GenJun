using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Core
{
    public interface IClienteRepository
    {
        Task<int> CountAsync();
        Task<IEnumerable<Cliente>> GetAllAsync();
        Task<IEnumerable<Cliente>> GetAllAsync(int page, int pageSize);
        Task<Cliente?> GetByIdAsync(int idCliente);
        Task<int> AddAsync(Cliente cliente);
        Task<int> UpdateAsync(Cliente cliente);
        Task<int> RemoveAsync(int idCliente);
    }
}
