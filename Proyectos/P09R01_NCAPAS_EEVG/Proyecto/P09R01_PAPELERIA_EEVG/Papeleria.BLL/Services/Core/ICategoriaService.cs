using Papeleria.BLL.Domain;
using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.BLL.Services.Core
{
    public interface ICategoriaService
    {
        Task<IEnumerable<CategoriaDomain>> ListarAsync();
    }
}
