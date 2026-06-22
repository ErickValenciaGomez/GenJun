using Papeleria.BLL.Domain;

namespace Papeleria.BLL.Services.Core
{
    public interface IProductoService
    {
        Task<IEnumerable<ProductoDomain>> ListarAsync();
        Task<ProductoDomain> ObtenerPorIdAsync(int idProducto);
        Task<int> InsertarAsync(ProductoDomain producto);
        Task<int> ActualizarAsync(ProductoDomain producto);
        Task<int> EliminarAsync(ProductoDomain producto);
    }
}