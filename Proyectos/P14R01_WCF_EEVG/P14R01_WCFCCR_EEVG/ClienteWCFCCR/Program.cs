using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using ClienteWCFCCR.ServiceReference1;

namespace ClienteWCFCCR
{
    internal class Program
    {
        static void Main(string[] args)
        {
            ServiceClient cliente = new ServiceClient();

            try
            {
                string[] camiones = cliente.ObtenerCamiones();
                string[] choferes = cliente.ObterChoferes();
                string[] rutas = cliente.ObtenerRutas();

                Console.WriteLine("Camiones en la base de datos:");
                foreach (string camion in camiones)
                {
                    Console.WriteLine("- " + camion);
                }
                Console.WriteLine();

                Console.WriteLine("Choferes en la base de datos:");
                foreach (string chofer in choferes)
                {
                    Console.WriteLine("- " + chofer);
                }
                Console.WriteLine();

                Console.WriteLine("Rutas en la base de datos:");
                foreach (string ruta in rutas)
                {
                    Console.WriteLine("- " + ruta);
                }
                Console.WriteLine();


                // Cerrar la conexion
                cliente.Close();
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
            }

            cliente.Close();
        }
    }
}
