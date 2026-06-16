using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using CapaEntidades;
using CapaNegocios;

namespace CapaWindowsForms
{
    public partial class frmPrincipal : Form
    {
        private readonly N_Camion objNegocioCamion = new N_Camion();
        private readonly N_Chofer objNegocioChofer = new N_Chofer();
        private readonly N_Ruta objNegocioRuta = new N_Ruta();
        public frmPrincipal()
        {
            InitializeComponent();
        }
        private void frmPrincipal_Load(object sender, EventArgs e)
        {
            // Disparamos manualmente el evento simulando que se cambió de pestaña
            tcTablas_SelectedIndexChanged(sender, e);
        }

        private void cargarCamiones ()
        {
            // Limpiar el DataGridView
            dgvCamiones.DataSource = null;
            dgvCamiones.DataSource = objNegocioCamion.ListarCamiones();
        }

        private void cargarChoferes()
        {
            dgvChoferes.DataSource = null;
            dgvChoferes.DataSource = objNegocioChofer.ListarChoferes();
        }

        private void cargarRutas()
        {
            dgvRutas.DataSource = null;
            dgvRutas.DataSource = objNegocioRuta.ListarRutas();
        }

        private void tcTablas_SelectedIndexChanged(object sender, EventArgs e)
        {
            switch (tcTablas.SelectedTab.Name)
            {
                case "tabCamiones":
                    cargarCamiones();
                    break;

                case "tabChoferes":
                    cargarChoferes();
                    break;

                case "tabRutas":
                    cargarRutas();
                    break;
            }
        }

        private void dgvCamiones_CellValueChanged(object sender, DataGridViewCellEventArgs e)
        {
            // Evitamos que falle cuando el DataGridView se está cargando por primera vez
            // e.RowIndex será -1 si el cambio ocurre en el encabezado de la columna
            if (e.RowIndex < 0) return;

            // 1. Obtenemos la fila y celdas que sufrió el cambio
            DataGridViewRow filaActual = dgvCamiones.Rows[e.RowIndex];
            DataGridViewCellCollection celdasActuales = filaActual.Cells;

            // 2. Extraemos los valores de las celdas
            E_Camion camionActualizado = new E_Camion
            {
                IdCamion = Convert.ToInt32(celdasActuales["IdCamion"].Value),
                Matricula = celdasActuales["Matricula"].Value.ToString(),
                TipoCamion = celdasActuales["TipoCamion"].Value.ToString(),
                Modelo = Convert.ToInt32(celdasActuales["Modelo"].Value),
                Marca = celdasActuales["Marca"].Value.ToString(),
                Capacidad = Convert.ToInt32(celdasActuales["Capacidad"].Value.ToString()),
                Kilometraje = Convert.ToDouble(celdasActuales["Kilometraje"].Value),
                Disponibilidad = Convert.ToBoolean(celdasActuales["Disponibilidad"].Value),
                UrlFoto = celdasActuales["UrlFoto"].Value.ToString(),
            };
        }
    }
}
