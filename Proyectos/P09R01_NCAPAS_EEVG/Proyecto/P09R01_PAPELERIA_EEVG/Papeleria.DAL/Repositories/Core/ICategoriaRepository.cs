using Papeleria.DAL.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Papeleria.DAL.Repositories.Core
{
    public interface ICategoriaRepository
    {
        Task<IEnumerable<Categoria>> ListarAsync();
    }
}
