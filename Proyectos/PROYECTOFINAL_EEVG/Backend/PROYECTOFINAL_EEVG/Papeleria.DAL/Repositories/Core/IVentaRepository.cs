using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Core
{
    public interface IVentaRepository
    {
        Task<int> CountAsync();
        Task<IEnumerable<Venta>> GetAllAsync();
        Task<IEnumerable<Venta>> GetAllAsync(int page);
        Task<Venta?> GetByIdAsync(int idVenta);
        Task<int> AddAsync(Venta venta);
        Task<int> UpdateAsync(Venta venta);
        Task<int> RemoveAsync(int idVenta);
    }
}
