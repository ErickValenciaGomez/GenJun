<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Camiones.aspx.cs" Inherits="CamionesWeb.Camiones" %>--%>

<%@ Page Title="Choferes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Choferes.aspx.cs" Inherits="CamionesWeb.Choferes" %>

<asp:Content ID="ContentStyles" ContentPlaceHolderID="PageStyles" runat="server">
    <style>
        .row-card-image {
            object-fit: contain;
        }
    </style>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="PageScripts" runat="server">
    <script>
        function validarMayorEdadCliente(source, args) {
            if (!args.Value) {
                args.IsValid = true; // El RequiredFieldValidator se encarga de si está vacío
                return;
            }

            // Convertir el valor del input a objeto Date
            var fechaNacimiento = new Date(args.Value);
            var hoy = new Date();

            // Calcular la fecha exacta en la que cumpliría 18 años
            var fechaMinima = new Date(fechaNacimiento.getFullYear() + 18, fechaNacimiento.getMonth(), fechaNacimiento.getDate());

            // Si la fecha mínima para tener 18 años es menor o igual a hoy, es mayor de edad
            if (fechaMinima <= hoy) {
                args.IsValid = true;
            } else {
                args.IsValid = false;
            }
        }
    </script>
</asp:Content>

<asp:Content ID="ContentCamiones" ContentPlaceHolderID="MainContent" runat="server">
    <%--<asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>--%>

    <asp:UpdatePanel ID="upCamiones" runat="server">
        <ContentTemplate>
            <div class="menu-page-container">
                <div class="container">
                    <div id="view-title" class="sticky-top d-flex align-items-center border-bottom border-danger border-3 pb-3 mb-4">
                        <div class="bg-danger text-white rounded-3 d-flex align-items-center justify-content-center shadow-sm" style="width: 50px; height: 50px;">
                            <i class="bi bi-person-vcard fs-3"></i>
                        </div>
                        <h2 class="display-6 fw-bold text-dark ms-3 mb-0">Choferes</h2>
                    </div>
                    <div class="modal fade" id="modalFormulario" tabindex="-1" aria-labelledby="modalFormularioLabel" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content border-0 shadow">

                                <div class="modal-header border-bottom-0 pt-4 px-4">
                                    <h5 class="modal-title fw-bold text-dark" id="modalFormularioLabel">Datos del Chofer</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>

                                <div class="modal-body px-4 pb-4">
                                    <p class="text-muted small mb-4">Complete los campos obligatorios para dar de alta al chofer en el sistema.</p>

                                    <div>
                                        <asp:HiddenField ID="hfIdChofer" runat="server" Value='<%# Eval("IdChofer") %>' />
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtNombre.ClientID%>" class="form-label small fw-bold text-secondary">Nombre</label>
                                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Carlos"></asp:TextBox>
                                        <asp:RequiredFieldValidator
                                            ID="rfvNombre"
                                            runat="server"
                                            ControlToValidate="txtNombre"
                                            ErrorMessage="Este campo es obligatorio"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtApPaterno.ClientID%>" class="form-label small fw-bold text-secondary">Apellido Paterno</label>
                                        <asp:TextBox ID="txtApPaterno" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Jiménez"></asp:TextBox>
                                        <asp:RequiredFieldValidator
                                            ID="rfvApPaterno"
                                            runat="server"
                                            ControlToValidate="txtApPaterno"
                                            ErrorMessage="Este campo es obligatorio"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtApMaterno.ClientID%>" class="form-label small fw-bold text-secondary">Apellido Materno</label>
                                        <asp:TextBox ID="txtApMaterno" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Pérez"></asp:TextBox>
                                        <asp:RequiredFieldValidator
                                            ID="rfvApMaterno"
                                            runat="server"
                                            ControlToValidate="txtApMaterno"
                                            ErrorMessage="Este campo es obligatorio"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>

                                    <div class="row g-3 mb-3">
                                        <div class="col-6">
                                            <label for="<%=txtTelefono.ClientID%>" class="form-label small fw-bold text-secondary">Teléfono</label>
                                            <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control rounded-3" placeholder="Ej. 2221194568" TextMode="Phone" MaxLength="10"></asp:TextBox>
                                            <asp:RequiredFieldValidator
                                                ID="rfvTelefono"
                                                runat="server"
                                                ControlToValidate="txtTelefono"
                                                ErrorMessage="Este campo es obligatorio"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                            <asp:RegularExpressionValidator
                                                ID="revTelefono"
                                                runat="server"
                                                ControlToValidate="txtTelefono"
                                                ValidationExpression="^.{0,10}$"
                                                ErrorMessage="El teléfono no puede tener más de 10 caracteres"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                        </div>
                                        <div class="col-6">
                                            <label for="<%=txtFechaNacimiento.ClientID%>" class="form-label small fw-bold text-secondary">Fecha de Nacimiento</label>
                                            <asp:TextBox ID="txtFechaNacimiento" runat="server" CssClass="form-control rounded-3" placeholder="Ej. 2024" TextMode="Date"></asp:TextBox>
                                            <asp:RequiredFieldValidator
                                                ID="rfvFechaNacimiento"
                                                runat="server"
                                                ControlToValidate="txtFechaNacimiento"
                                                ErrorMessage="Este campo es obligatorio"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                            <asp:CustomValidator
                                                ID="cvFechaNacimiento"
                                                runat="server"
                                                ControlToValidate="txtFechaNacimiento"
                                                ClientValidationFunction="validarMayorEdadCliente"
                                                OnServerValidate="cvMayorEdad_ServerValidate"
                                                ErrorMessage="El chofer debe ser mayor de 18 años"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtLicencia.ClientID%>" class="form-label small fw-bold text-secondary">Licencia</label>
                                        <asp:TextBox ID="txtLicencia" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. LIC-A-12345"></asp:TextBox>
                                        <asp:RequiredFieldValidator
                                            ID="rfvLicencia"
                                            runat="server"
                                            ControlToValidate="txtLicencia"
                                            ErrorMessage="Este campo es obligatorio"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtUrlFoto.ClientID%>" class="form-label small fw-bold text-secondary">Url de la foto</label>
                                        <asp:TextBox ID="txtUrlFoto" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="http://example.com/fotos/camion.jpg"></asp:TextBox>
                                        <asp:RequiredFieldValidator
                                            ID="rfvUrlFoto"
                                            runat="server"
                                            ControlToValidate="txtUrlFoto"
                                            ErrorMessage="Este campo es obligatorio"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>
                                    <div class="form-check form-switch mb-2">
                                        <label for="<%=chkDisponible.ClientID%>" class="form-check-label small fw-semibold text-dark">Disponible para asignación inmediata</label>
                                        <asp:CheckBox ID="chkDisponible" runat="server" Checked="true" />
                                    </div>
                                </div>

                                <div class="modal-footer border-top-0 d-flex gap-2 justify-content-end px-4 pb-4 pt-0">
                                    <button type="button" class="btn btn-light rounded-pill px-4 text-secondary border" data-bs-dismiss="modal">Cancelar</button>
                                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar Chofer" OnClick="btnGuardar_Click" CssClass="btn btn-primary rounded-pill px-4" />
                                </div>

                            </div>
                        </div>
                    </div>

                    <div class="modal fade" id="modalEliminar" tabindex="-1" aria-hidden="true">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title">Confirmar eliminación</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                </div>
                                <div class="modal-body">
                                    ¿Estás seguro de que deseas eliminar este elemento? Esta acción no se puede deshacer.
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                                    <asp:Button ID="btnConfirmarEliminar" runat="server" Text="Eliminar"
                                        CssClass="btn btn-danger" OnClick="btnConfirmarEliminar_Click" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="filtros">
                        <label>Filtrar por:</label>
                        <asp:DropDownList ID="ddlFiltro" runat="server" AutoPostBack="false">
                            <asp:ListItem Value="0" Selected="True">Todos</asp:ListItem>
                            <asp:ListItem Value="1">Disponibles</asp:ListItem>
                            <asp:ListItem Value="2">No Disponibles</asp:ListItem>
                        </asp:DropDownList>
                        <asp:LinkButton ID="btnFiltrar" runat="server"
                            CssClass="btn btn-danger rounded-pill shadow-lg" OnClick="btnFiltrar_Click" CausesValidation="false">
                            <i class="bi bi-search"></i> Filtrar
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnActualizar" runat="server"
                            CssClass="btn btn-warning rounded-pill shadow-lg" OnClick="btnActualizar_Click" CausesValidation="false">
                            <i class="bi bi-arrow-clockwise"></i> Actualizar
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnAgregar" runat="server"
                            CssClass="btn btn-success rounded-pill shadow-lg"
                            OnClick="btnAgregar_Click"
                            CausesValidation="false">
                    <i class="bi bi-plus-lg"></i> Agregar
                        </asp:LinkButton>
                    </div>

                    <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
                        <asp:Label ID="lblMensaje" runat="server"></asp:Label>
                        <asp:LinkButton ID="btnCerrar" runat="server" OnClick="btnCerrar_Click" CssClass="btn-close"></asp:LinkButton>
                    </asp:Panel>

                    <div class="gridview-container-menu">
                        <asp:GridView ID="gvChoferes" runat="server"
                            AutoGenerateColumns="False"
                            EmptyDataText="No se encontraron camiones registrados"
                            GridLines="None"
                            ShowHeader="false">
                            <%-- Ocultamos el header clásico de tabla ya que no aplica a un catálogo --%>
                            <Columns>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <div class="row-card">

                                            <div class="row-card-image-wrapper">
                                                <img
                                                    src="<%# Eval("UrlFoto") %>"
                                                    onerror="this.onerror=null; this.src='https://cdn-icons-png.flaticon.com/512/149/149071.png';"
                                                    class="row-card-image"
                                                    alt="Camión" />
                                                <span class='badge-floating <%# (bool)Eval("Disponibilidad") ? "badge-status-disponible" : "badge-status-no-disponible" %>'>
                                                    <%# (bool)Eval("Disponibilidad") ? "★ Disponible" : "✕ Ocupado" %>
                                                </span>
                                            </div>

                                            <div class="row-card-body">
                                                <div class="row-card-category"><%# Eval("NombreCompleto") %></div>
                                                <h3 class="row-card-title"><%# String.Format("{0:dd/MM/yyyy}", Eval("FechaNacimiento")) %></h3>

                                                <div class="row-card-footer">
                                                    <div class="row-card-price-area">
                                                        <div class="row-card-price">
                                                            <%# Eval("Licencia") %>
                                                        </div>
                                                    </div>
                                                    <div class="button-group">
                                                        <asp:LinkButton
                                                            ID="btnEditar"
                                                            runat="server"
                                                            CssClass="btn btn-info shadow-lg"
                                                            OnClick="btnEditar_Click"
                                                            CausesValidation="false"
                                                            CommandArgument='<%# Eval("IdChofer") %>'>
                                                        <i class="bi bi-pencil"></i>
                                                        </asp:LinkButton>
                                                        <asp:LinkButton
                                                            ID="btnEliminar"
                                                            runat="server"
                                                            CssClass="btn btn-danger shadow-lg"
                                                            OnClick="btnEliminar_Click"
                                                            CausesValidation="false"
                                                            CommandArgument='<%# Eval("IdChofer")%>'>
                                                        <i class="bi bi-trash"></i>
                                                        </asp:LinkButton>
                                                        <div class="button-group">
                                                        </div>
                                                    </div>

                                                </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>

                </div>
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
