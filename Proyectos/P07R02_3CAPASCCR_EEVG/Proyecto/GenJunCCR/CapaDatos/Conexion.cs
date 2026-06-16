using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CapaDatos
{
    public class Conexion
    {
        private static string cadenaConextion =
            "Server=.;Database=GenJunCCR;Trusted_Connection=True;";

        // Método para obtener conexión
        public static SqlConnection ObtenerConexion()
        {

            SqlConnection conn = new SqlConnection(cadenaConextion);
            try
            {
                conn.Open();
                return conn;
            }
            catch(Exception ex)
            {
                throw new Exception("Error al conectar con la base de datos: " + ex.Message);
            }
        }

        public static bool ProbarConexion()
        {
            try
            {
                using (SqlConnection conn = ObtenerConexion())
                {
                    return conn.State == System.Data.ConnectionState.Open;
                }
            }
            catch
            {
                return false;
            }
        }
    }
}
