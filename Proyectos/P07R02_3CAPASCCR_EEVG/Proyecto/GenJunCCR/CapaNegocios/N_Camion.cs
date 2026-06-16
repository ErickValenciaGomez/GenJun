using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using CapaDatos;
using CapaEntidades;
using Microsoft.SqlServer.Server;

namespace CapaNegocios
{
    public class N_Camion
    {
        private D_Camion objDatos = new D_Camion();
        public List<E_Camion> ListarCamiones(bool? disponibilidad = null)
        {
            try
            {
                return objDatos.ListarCamiones(disponibilidad);
            }
            catch (Exception ex)
            {
                throw new Exception("Error en capa de negocios: " + ex.Message);
            }
        }

        public string InsertCamion(E_Camion camion)
        {
            try
            {
                // Validaciones de negocio
                if (string.IsNullOrEmpty(camion.Matricula))
                    return "La matrícula es obligatoria";

                if (string.IsNullOrEmpty(camion.TipoCamion))
                    return "El tipo de camión es obligatorio";

                if (camion.Modelo < 1900 || camion.Modelo > DateTime.Now.Year + 1)
                    return "El modelo debe estar entre 1900 y " + (DateTime.Now.Year + 1);

                if (string.IsNullOrEmpty(camion.Marca))
                    return "La marca es obligatoria";

                if (camion.Capacidad <= 0)
                    return "La capacidad debe ser mayor a 0";

                if (camion.Kilometraje < 0)
                    return "El kilometraje no puede ser negativo";

                // Verificar si existe la matrícula
                if (objDatos.ExisteMatricula(camion.Matricula))
                    return "Ya existe un camión con esa matrícula";

                // Insertar
                if (objDatos.InsertarCamion(camion))
                    return "OK";
                else
                    return "No se pudo insertar el camión";
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        public string ActualizarCamion(E_Camion camion)
        {
            try
            {
                // Validaciones similares al insertar
                if (string.IsNullOrEmpty(camion.Matricula))
                    return "La matrícula es obligatoria";

                if (camion.Modelo < 1900 || camion.Modelo > DateTime.Now.Year + 1)
                    return "El modelo no es válido";

                if (camion.Capacidad <= 0)
                    return "La capacidad debe ser mayor a 0";

                if (objDatos.ActualizarCamion(camion))
                    return "OK";
                else
                    return "No se pudo actualizar el camión";
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        public string EliminarCamion(int idCamion)
        {
            try
            {
                if (objDatos.EliminarCamion(idCamion))
                    return "OK";
                else
                    return "No se puedo eliminar el camión";
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        public E_Camion ObtenerCamionPorID(int idCamion)
        {
            try
            {
                return objDatos.ObtenerCamionPorID(idCamion);
            }
            catch (Exception ex)
            {
                throw new Exception("Error: " + ex.Message);
            }
        }

        public bool ExisteMatricula(string matricula)
        {
            try
            {
                return objDatos.ExisteMatricula(matricula);
            }
            catch (Exception ex)
            {
                throw new Exception("Error: " + ex.Message);
            }
        }
    }
}
