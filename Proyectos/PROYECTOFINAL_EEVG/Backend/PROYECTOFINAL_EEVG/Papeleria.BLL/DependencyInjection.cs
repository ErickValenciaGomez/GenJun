using System;
using System.Collections.Generic;
using System.Text;
using Microsoft.Extensions.DependencyInjection;
using Papeleria.BLL.Services.Core;
using Papeleria.BLL.Services.Persistence;
using Papeleria.DAL;

namespace Papeleria.BLL
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddBusinessLogic(this IServiceCollection services, string connectionString)
        {
            // 1. Registra lo de la DAL pasándole la cadena de conexión que viene desde el MVC
            services.AddDataAccess(connectionString);

            // 2. Registra los servicios propios de la BLL
            services.AddTransient<ICategoriaService, CategoriaService>();
            services.AddTransient<IProductoService, ProductoService>();
            services.AddTransient<IVentaService, VentaService>();
            services.AddTransient<IClienteService, ClienteService>();

            return services;
        }
    }
}
