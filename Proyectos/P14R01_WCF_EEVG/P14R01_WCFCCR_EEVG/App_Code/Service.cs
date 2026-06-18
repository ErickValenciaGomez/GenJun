using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;

// NOTA: puede usar el comando "Rename" del menú "Refactorizar" para cambiar el nombre de clase "Service1" en el código, en svc y en el archivo de configuración.
public class Service : IService
{
	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}

	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}

	public List<string> ObtenerCamiones ()
	{
        List<string> camiones = new List<string>();

        // Obtener cadena de conexión
        string connStr = ConfigurationManager
            .ConnectionStrings["ConexionSQL"]
            .ConnectionString;

        // Conectar a la BD
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT TipoCamion, Marca, Modelo FROM Camiones",
                conn
            );
            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                camiones.Add(
                    string.Format("{0} {1} {2}", reader["TipoCamion"].ToString(), reader["Marca"].ToString(), reader["Modelo"].ToString())
                );
            }
        }

        return camiones;
    }

	public List<string> ObterChoferes ()
	{
        List<string> choferes = new List<string>();

        // Obtener cadena de conexión
        string connStr = ConfigurationManager
            .ConnectionStrings["ConexionSQL"]
            .ConnectionString;

        // Conectar a la BD
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT Nombre, ApPaterno, ApMaterno FROM Choferes",
                conn
            );
            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                choferes.Add(
                    string.Format("{0} {1} {2}", reader["Nombre"].ToString(), reader["ApPaterno"].ToString(), reader["ApMaterno"].ToString())
                );
            }
        }

        return choferes;
    }

    public List<string> ObtenerRutas()
    {
        List<string> rutas = new List<string>();

        // Obtener cadena de conexión
        string connStr = ConfigurationManager
            .ConnectionStrings["ConexionSQL"]
            .ConnectionString;

        // Conectar a la BD
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT Origen, Destino FROM Rutas",
                conn
            );
            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                rutas.Add(
                    string.Format("{0} -> {1}", reader["Origen"].ToString(), reader["Destino"].ToString())
                );
            }
        }

        return rutas;
    }
}
