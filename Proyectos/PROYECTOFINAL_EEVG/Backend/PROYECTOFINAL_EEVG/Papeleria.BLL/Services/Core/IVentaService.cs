using Papeleria.BLL.Domain;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Core
{
    public interface IVentaService
    {
        Task<int> CountAsync();
        Task<IEnumerable<VentaDomain>> GetAllAsync();
        Task<IEnumerable<VentaDomain>> GetAllAsync(int page);
        Task<VentaDomain> GetByIdAsync(int idVenta);
        Task<int> AddAsync(VentaDomain venta);
        Task<int> UpdateAsync(VentaDomain venta);
        Task<int> RemoveAsync(int idVenta);
    }
}
