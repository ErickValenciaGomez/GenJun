using Papeleria.DAL.Models;

namespace Papeleria.DAL.Repositories.Core
{
    public interface IProductoRepository
    {
        Task<int> CountAsync();
        Task<IEnumerable<Producto>> GetAllAsync();
        Task<IEnumerable<Producto>> GetAllAsync(int page);
        Task<Producto?> GetByIdAsync(int idProducto);
        Task<int> AddAsync(Producto producto);
        Task<int> UpdateAsync(Producto producto);
        Task<int> RemoveAsync(int idProducto);
    }
}