using Papeleria.BLL.Domain;

namespace Papeleria.BLL.Services.Core
{
    public interface IProductoService
    {
        Task<int> CountAsync();
        Task<IEnumerable<ProductoDomain>> GetAllAsync();
        Task<IEnumerable<ProductoDomain>> GetAllAsync(int page);
        Task<ProductoDomain> GetByIdAsync(int idProducto);
        Task<int> AddAsync(ProductoDomain producto);
        Task<int> UpdateAsync(ProductoDomain producto);
        Task<int> RemoveAsync(int idProducto);
    }
}