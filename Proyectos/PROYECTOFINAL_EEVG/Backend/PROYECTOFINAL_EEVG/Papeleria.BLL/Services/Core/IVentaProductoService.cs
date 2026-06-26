using Papeleria.BLL.Domain;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Core
{
    public interface IVentaProductoService
    {
        Task<int> CountAsync();
        Task<IEnumerable<VentaProductoDomain>> GetAllAsync();
        Task<IEnumerable<VentaProductoDomain>> GetAllAsync(int page, int pageSize);
        Task<VentaProductoDomain> GetByIdAsync(int idVentaProducto);
        Task<int> AddAsync(VentaProductoDomain idVentaProducto);
        Task<int> UpdateAsync(VentaProductoDomain idVentaProducto);
        Task<int> RemoveAsync(int idVentaProducto);
    }
}
