using Papeleria.DAL.Models;

namespace Papeleria.DAL.Repositories.Core
{
    public interface IProductoRepository
    {
        Task<IEnumerable<Producto>> ObtenerTodoAsync();
        Task<Producto?> ObtenerPorId(int idProducto);
        Task<int> InsertarAsync(Producto producto);
        Task<int> ActualizarAsync(Producto producto);
        Task<int> EliminarAsync(Producto producto);
    }
}