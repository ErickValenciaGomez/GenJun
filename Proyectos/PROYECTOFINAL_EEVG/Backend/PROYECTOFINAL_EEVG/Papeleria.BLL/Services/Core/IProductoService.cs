using Papeleria.BLL.Domain;

namespace Papeleria.BLL.Services.Core
{
    public interface IProductoService
    {
        Task<IEnumerable<ProductoDomain>> GetAllAsync();
        Task<ProductoDomain> GetByIdAsync(int idProducto);
        Task<int> AddAsync(ProductoDomain producto);
        Task<int> UpdateAsync(ProductoDomain producto);
        Task<int> RemoveAsync(int idProducto);
    }
}