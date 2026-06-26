using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Core
{
    public interface IVentaProductoRepository
    {
        Task<int> CountAsync();
        Task<IEnumerable<VentaProducto>> GetAllAsync();
        Task<IEnumerable<VentaProducto>> GetAllAsync(int page, int pageSize);
        Task<VentaProducto?> GetByIdAsync(int idVentaProducto);
        Task<int> AddAsync(VentaProducto ventaProducto);
        Task<int> UpdateAsync(VentaProducto ventaProducto);
        Task<int> RemoveAsync(int idVentaProducto);
    }
}
