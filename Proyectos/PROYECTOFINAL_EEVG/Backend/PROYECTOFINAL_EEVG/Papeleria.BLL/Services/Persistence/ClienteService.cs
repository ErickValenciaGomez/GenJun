using Papeleria.BLL.Domain;
using Papeleria.BLL.Extension;
using Papeleria.BLL.Services.Core;
using Papeleria.DAL.Repositories.Core;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Persistence
{
    public class ClienteService : IClienteService
    {
        private readonly IClienteRepository _clienteRepository;
        public ClienteService(IClienteRepository clienteRepository)
        {
            _clienteRepository = clienteRepository;
        }

        public async Task<int> CountAsync()
        {
            return await _clienteRepository.CountAsync();
        }

        public async Task<IEnumerable<ClienteDomain>> GetAllAsync()
        {
            var clientes = await _clienteRepository.GetAllAsync();
            return clientes.ToDomainList();
        }
        public async Task<IEnumerable<ClienteDomain>> GetAllAsync(int page = 1, int pageSize = 10)
        {
            var clientes = await _clienteRepository.GetAllAsync(page, pageSize);
            return clientes.ToDomainList();
        }
        public async Task<ClienteDomain> GetByIdAsync(int idCliente)
        {
            var cliente = await _clienteRepository.GetByIdAsync(idCliente);
            if (cliente is null)
            {
                throw new KeyNotFoundException("No se encontró un cliente con este id");
            }
            return cliente.ToDomain();
        }

        public async Task<int> AddAsync(ClienteDomain cliente)
        {
            var entity = cliente.ToEntity();
            var filasAfectadas = await _clienteRepository.AddAsync(entity);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo insertar este producto");
            }
            cliente.IdCliente = entity.IdCliente;
            return filasAfectadas;
        }

        public async Task<int> UpdateAsync(ClienteDomain cliente)
        {
            var entity = cliente.ToEntity();
            return await _clienteRepository.UpdateAsync(entity);
        }

        public async Task<int> RemoveAsync(int idCliente)
        {
            var filasAfectadas = await _clienteRepository.RemoveAsync(idCliente);
            if (filasAfectadas == 0)
            {
                throw new InvalidOperationException("No se pudo eliminar este cliente");
            }
            return filasAfectadas;
        }
    }
}
