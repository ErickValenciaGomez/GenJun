namespace CapaWindowsForms
{
    partial class frmPrincipal
    {
        /// <summary>
        /// Variable del diseñador necesaria.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Limpiar los recursos que se estén usando.
        /// </summary>
        /// <param name="disposing">true si los recursos administrados se deben desechar; false en caso contrario.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Código generado por el Diseñador de Windows Forms

        /// <summary>
        /// Método necesario para admitir el Diseñador. No se puede modificar
        /// el contenido de este método con el editor de código.
        /// </summary>
        private void InitializeComponent()
        {
            this.dgvRutas = new System.Windows.Forms.DataGridView();
            this.tcTablas = new System.Windows.Forms.TabControl();
            this.tabCamiones = new System.Windows.Forms.TabPage();
            this.dgvCamiones = new System.Windows.Forms.DataGridView();
            this.tabChoferes = new System.Windows.Forms.TabPage();
            this.dgvChoferes = new System.Windows.Forms.DataGridView();
            this.tabRutas = new System.Windows.Forms.TabPage();
            ((System.ComponentModel.ISupportInitialize)(this.dgvRutas)).BeginInit();
            this.tcTablas.SuspendLayout();
            this.tabCamiones.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvCamiones)).BeginInit();
            this.tabChoferes.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvChoferes)).BeginInit();
            this.tabRutas.SuspendLayout();
            this.SuspendLayout();
            // 
            // dgvRutas
            // 
            this.dgvRutas.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvRutas.Location = new System.Drawing.Point(0, 3);
            this.dgvRutas.Name = "dgvRutas";
            this.dgvRutas.RowHeadersWidth = 62;
            this.dgvRutas.RowTemplate.Height = 28;
            this.dgvRutas.Size = new System.Drawing.Size(1566, 652);
            this.dgvRutas.TabIndex = 3;
            // 
            // tcTablas
            // 
            this.tcTablas.Controls.Add(this.tabCamiones);
            this.tcTablas.Controls.Add(this.tabChoferes);
            this.tcTablas.Controls.Add(this.tabRutas);
            this.tcTablas.Location = new System.Drawing.Point(12, 12);
            this.tcTablas.Name = "tcTablas";
            this.tcTablas.SelectedIndex = 0;
            this.tcTablas.Size = new System.Drawing.Size(1577, 688);
            this.tcTablas.TabIndex = 4;
            this.tcTablas.SelectedIndexChanged += new System.EventHandler(this.tcTablas_SelectedIndexChanged);
            // 
            // tabCamiones
            // 
            this.tabCamiones.Controls.Add(this.dgvCamiones);
            this.tabCamiones.Location = new System.Drawing.Point(4, 29);
            this.tabCamiones.Name = "tabCamiones";
            this.tabCamiones.Padding = new System.Windows.Forms.Padding(3);
            this.tabCamiones.Size = new System.Drawing.Size(1569, 655);
            this.tabCamiones.TabIndex = 0;
            this.tabCamiones.Text = "Camiones";
            this.tabCamiones.UseVisualStyleBackColor = true;
            // 
            // dgvCamiones
            // 
            this.dgvCamiones.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvCamiones.Location = new System.Drawing.Point(0, 1);
            this.dgvCamiones.Name = "dgvCamiones";
            this.dgvCamiones.RowHeadersWidth = 62;
            this.dgvCamiones.RowTemplate.Height = 28;
            this.dgvCamiones.Size = new System.Drawing.Size(1569, 652);
            this.dgvCamiones.TabIndex = 3;
            this.dgvCamiones.CellValueChanged += new System.Windows.Forms.DataGridViewCellEventHandler(this.dgvCamiones_CellValueChanged);
            // 
            // tabChoferes
            // 
            this.tabChoferes.Controls.Add(this.dgvChoferes);
            this.tabChoferes.Location = new System.Drawing.Point(4, 29);
            this.tabChoferes.Name = "tabChoferes";
            this.tabChoferes.Padding = new System.Windows.Forms.Padding(3);
            this.tabChoferes.Size = new System.Drawing.Size(1569, 655);
            this.tabChoferes.TabIndex = 1;
            this.tabChoferes.Text = "Choferes";
            this.tabChoferes.UseVisualStyleBackColor = true;
            // 
            // dgvChoferes
            // 
            this.dgvChoferes.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvChoferes.Location = new System.Drawing.Point(0, 0);
            this.dgvChoferes.Name = "dgvChoferes";
            this.dgvChoferes.RowHeadersWidth = 62;
            this.dgvChoferes.RowTemplate.Height = 28;
            this.dgvChoferes.Size = new System.Drawing.Size(1569, 655);
            this.dgvChoferes.TabIndex = 3;
            // 
            // tabRutas
            // 
            this.tabRutas.Controls.Add(this.dgvRutas);
            this.tabRutas.Location = new System.Drawing.Point(4, 29);
            this.tabRutas.Name = "tabRutas";
            this.tabRutas.Size = new System.Drawing.Size(1569, 655);
            this.tabRutas.TabIndex = 2;
            this.tabRutas.Text = "Rutas";
            this.tabRutas.UseVisualStyleBackColor = true;
            // 
            // frmPrincipal
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(9F, 20F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1613, 712);
            this.Controls.Add(this.tcTablas);
            this.Name = "frmPrincipal";
            this.Text = "GenJun CCR";
            this.Load += new System.EventHandler(this.frmPrincipal_Load);
            ((System.ComponentModel.ISupportInitialize)(this.dgvRutas)).EndInit();
            this.tcTablas.ResumeLayout(false);
            this.tabCamiones.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.dgvCamiones)).EndInit();
            this.tabChoferes.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.dgvChoferes)).EndInit();
            this.tabRutas.ResumeLayout(false);
            this.ResumeLayout(false);

        }

        #endregion
        private System.Windows.Forms.DataGridView dgvRutas;
        private System.Windows.Forms.TabControl tcTablas;
        private System.Windows.Forms.TabPage tabCamiones;
        private System.Windows.Forms.TabPage tabChoferes;
        private System.Windows.Forms.TabPage tabRutas;
        private System.Windows.Forms.DataGridView dgvCamiones;
        private System.Windows.Forms.DataGridView dgvChoferes;
    }
}

