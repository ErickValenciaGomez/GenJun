<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Camiones.aspx.cs" Inherits="CamionesWeb.Camiones" %>--%>

<%@ Page Title="Rutas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Rutas.aspx.cs" Inherits="CamionesWeb.Rutas" %>

<asp:Content ID="ContentStyles" ContentPlaceHolderID="PageStyles" runat="server">
    <style>
        .row-card-image {
            object-fit: contain;
        }

        /* Asegura que el componente de Google flote sobre el resto */
        #autocomplete-container {
            position: relative;
            z-index: 1050;
        }

        /* Ajusta el diseño del componente */
        gmp-place-autocomplete {
            width: 100%;
            position: absolute;
            top: 0;
            left: 0;
        }
    </style>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="PageScripts" runat="server">
    <script>
        function validarFechasHorasCliente(source, args) {
            // Obtenemos el ID dinámico del campo de salida
            const idSalida = '<%=txtFechaSalida.ClientID%>';
            const txtSalida = document.getElementById(idSalida);

            // Si alguno de los dos campos está vacío, dejamos que actúen los RequiredFieldValidator
            if (!txtSalida.value || !args.Value) {
                args.IsValid = true;
                return;
            }

            // Convertimos ambos strings de fecha y hora a objetos Date
            const fechaSalida = new Date(txtSalida.value);
            const fechaLlegada = new Date(args.Value);

            // Validamos que Llegada sea ESTRICTAMENTE MAYOR que Salida
            if (fechaLlegada > fechaSalida) {
                args.IsValid = true;
            } else {
                args.IsValid = false;
            }
        }
    </script>
</asp:Content>

<asp:Content ID="ContentCamiones" ContentPlaceHolderID="MainContent" runat="server">
    <asp:UpdatePanel ID="upCamiones" runat="server">
        <ContentTemplate>
            <div class="menu-page-container">
                <div class="container">
                    <div id="view-title" class="sticky-top d-flex align-items-center border-bottom border-danger border-3 pb-3 mb-4">
                        <div class="bg-danger text-white rounded-3 d-flex align-items-center justify-content-center shadow-sm" style="width: 50px; height: 50px;">
                            <i class="bi bi-signpost-2 fs-3"></i>
                        </div>
                        <h2 class="display-6 fw-bold text-dark ms-3 mb-0">Rutas</h2>
                    </div>
                    <div class="modal fade" id="modalFormulario" tabindex="-1" aria-labelledby="modalFormularioLabel" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered modal-lg">
                            <div class="modal-content border-0 shadow">

                                <div class="modal-header border-bottom-0 pt-4 px-4">
                                    <h5 class="modal-title fw-bold text-dark" id="modalFormularioLabel">Datos de la ruta</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>

                                <div class="modal-body px-4 pb-4">
                                    <p class="text-muted small mb-4">Complete los campos obligatorios para dar de alta la ruta en el sistema.</p>

                                    <div>
                                        <asp:HiddenField ID="hfIdRuta" runat="server" Value='<%# Eval("IdChofer") %>' />
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=ddlIdChofer.ClientID%>" class="form-label small fw-bold text-secondary">Chofer</label>
                                        <asp:DropDownList ID="ddlIdChofer" runat="server" AutoPostBack="false" CssClass="form-control rounded-3 w-100- mw-100">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=ddlIdCamion.ClientID%>" class="form-label small fw-bold text-secondary">Camión</label>
                                        <asp:DropDownList ID="ddlIdCamion" runat="server" AutoPostBack="false" CssClass="form-control rounded-3 w-100- mw-100">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="row g-3 mb-3">
                                        <div class="col-6">
                                            <label for="<%=txtOrigen.ClientID%>" class="form-label small fw-bold text-secondary">Origen</label>
                                            <asp:TextBox ID="txtOrigen" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Monterrey"></asp:TextBox>
                                            <asp:RequiredFieldValidator
                                                ID="rfvOrigen"
                                                runat="server"
                                                ControlToValidate="txtOrigen"
                                                ErrorMessage="Este campo es obligatorio"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                        </div>

                                        <div class="col-6">
                                            <label for="<%=txtDestino.ClientID%>" class="form-label small fw-bold text-secondary">Destino</label>
                                            <asp:TextBox ID="txtDestino" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Veracruz"></asp:TextBox>
                                            <asp:RequiredFieldValidator
                                                ID="rfvDestino"
                                                runat="server"
                                                ControlToValidate="txtDestino"
                                                ErrorMessage="Este campo es obligatorio"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="row g-3 mb-3">
                                        <div class="col-6">
                                            <label for="<%=txtFechaSalida.ClientID%>" class="form-label small fw-bold text-secondary">Fecha de Salida</label>
                                            <asp:TextBox ID="txtFechaSalida" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. 01/06/2026" TextMode="DateTimeLocal"></asp:TextBox>
                                            <asp:RequiredFieldValidator
                                                ID="rfvFechaSalida"
                                                runat="server"
                                                ControlToValidate="txtFechaSalida"
                                                ErrorMessage="Este campo es obligatorio"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                        </div>
                                        <div class="col-6">
                                            <label for="<%=txtFechaLlegada.ClientID%>" class="form-label small fw-bold text-secondary">Fecha de Llegada</label>
                                            <asp:TextBox ID="txtFechaLlegada" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. 03/06/2026" TextMode="DateTimeLocal"></asp:TextBox>
                                            <asp:RequiredFieldValidator
                                                ID="rfvFechaLlegada"
                                                runat="server"
                                                ControlToValidate="txtFechaLlegada"
                                                ErrorMessage="Este campo es obligatorio"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                            <asp:CustomValidator
                                                ID="cvCompararFechas"
                                                runat="server"
                                                ControlToValidate="txtFechaLlegada"
                                                ClientValidationFunction="validarFechasHorasCliente"
                                                OnServerValidate="cvCompararFechas_ServerValidate"
                                                ErrorMessage="La fecha de llegada debe ser posterior a la de salida"
                                                ForeColor="Red"
                                                Display="Dynamic" />
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtDistancia.ClientID%>" class="form-label small fw-bold text-secondary">Distancia (km)</label>
                                        <asp:TextBox ID="txtDistancia" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. 280"></asp:TextBox>
                                        <asp:RequiredFieldValidator
                                            ID="rfvDistancia"
                                            runat="server"
                                            ControlToValidate="txtDistancia"
                                            ErrorMessage="Este campo es obligatorio"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>

                                    <div class="form-check form-switch mb-2">
                                        <label for="<%=chkATiempo.ClientID%>" class="form-check-label small fw-semibold text-dark">A tiempo</label>
                                        <asp:CheckBox ID="chkATiempo" runat="server" Checked="true" />
                                    </div>
                                </div>

                                <div class="modal-footer border-top-0 d-flex gap-2 justify-content-end px-4 pb-4 pt-0">
                                    <button type="button" class="btn btn-light rounded-pill px-4 text-secondary border" data-bs-dismiss="modal">Cancelar</button>
                                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar Ruta" OnClick="btnGuardar_Click" CssClass="btn btn-primary rounded-pill px-4" />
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
                            <asp:ListItem Value="1">A tiempo</asp:ListItem>
                            <asp:ListItem Value="2">No a tiempo</asp:ListItem>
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
                            OnClick="btnAgregar_Click" CausesValidation="false">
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
                                            <div class="row-card-image-wrapper d-flex justify-content-between align-items-center w-100 p-2">
                                                <img
                                                    src="map.img"
                                                    onerror="this.onerror=null; this.src='https://images.seeklogo.com/logo-png/26/1/new-google-maps-icon-logo-png_seeklogo-268336.png';"
                                                    class="row-card-image"
                                                    alt="Camión" />
                                                <asp:HyperLink ID="lnkMapa" runat="server"
                                                    NavigateUrl='<%# String.Format("https://www.google.com/maps/dir/?api=1&origin={0}&destination={1}", HttpUtility.UrlEncode(Eval("Origen").ToString()), HttpUtility.UrlEncode(Eval("Destino").ToString())) %>'
                                                    Target="_blank"
                                                    CssClass="btn btn-info">
                                                    Ver ruta en Google Maps 
                                                </asp:HyperLink>
                                                <span class='badge-floating <%# (bool)Eval("ATiempo") ? "badge-status-disponible" : "badge-status-no-disponible" %>'>
                                                    <%# (bool)Eval("ATiempo") ? "★ A tiempo" : "✕ No a tiempo" %>
                                                </span>
                                            </div>

                                            <div class="row-card-body">
                                                <div class="row-card-category"><%# Eval("FechaSalida", "{0:dd/MM/yyyy hh:mm tt}") %> - <%# Eval("FechaLlegada", "{0:dd/MM/yyyy hh:mm tt}") %></div>
                                                <h3 class="row-card-title"><%# Eval("Origen") %> - <%# Eval("Destino") %></h3>

                                                <div class="row-card-footer">
                                                    <div class="row-card-price-area">
                                                        <div class="row-card-price">
                                                            <%# Eval("Distancia") %> <span>km</span>
                                                        </div>
                                                        <%--    <div class="row-card-subtext">
                                                            <span>⏱ <%# String.Format("{0:N2}", Eval("Kilometraje")) %> km</span>
                                                        </div>--%>
                                                    </div>
                                                    <div class="button-group">
                                                        <asp:LinkButton
                                                            ID="btnEditar"
                                                            runat="server"
                                                            CssClass="btn btn-info shadow-lg"
                                                            OnClick="btnEditar_Click"
                                                            CausesValidation="false"
                                                            CommandArgument='<%# Eval("IdRuta") %>'>
                                                        <i class="bi bi-pencil"></i>
                                                        </asp:LinkButton>
                                                        <asp:LinkButton
                                                            ID="btnEliminar"
                                                            runat="server"
                                                            CssClass="btn btn-danger shadow-lg"
                                                            OnClick="btnEliminar_Click"
                                                            CausesValidation="false"
                                                            CommandArgument='<%# Eval("IdRuta")%>'>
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
