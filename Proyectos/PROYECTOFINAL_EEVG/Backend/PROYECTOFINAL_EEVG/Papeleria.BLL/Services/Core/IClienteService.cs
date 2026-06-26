using Papeleria.BLL.Domain;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Core
{
    public interface IClienteService
    {
        Task<int> CountAsync();
        Task<IEnumerable<ClienteDomain>> GetAllAsync();
        Task<IEnumerable<ClienteDomain>> GetAllAsync(int page, int pageSize);
        Task<ClienteDomain> GetByIdAsync(int idCliente);
        Task<int> AddAsync(ClienteDomain cliente);
        Task<int> UpdateAsync(ClienteDomain cliente);
        Task<int> RemoveAsync(int idCliente);
    }
}
