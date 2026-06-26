using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Papeleria.DAL.Models;
using Papeleria.DAL.Repositories.Core;
using Papeleria.DAL.Repositories.Persistence;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddDataAccess(this IServiceCollection services, string connectionString)
        {
            services.AddDbContext<PapeleriaContext>(options =>
                options.UseSqlServer(connectionString));

            services.AddScoped<ICategoriaRepository, CategoriaRepository>();
            services.AddScoped<IProductoRepository, ProductoRepository>();
            services.AddScoped<IVentaRepository, VentaRepository>();
            services.AddScoped<IClienteRepository, ClienteRepository>();

            return services;
        }
    }
}
