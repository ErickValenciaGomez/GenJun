<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Camiones.aspx.cs" Inherits="CamionesWeb.Camiones" %>--%>

<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Rutas.aspx.cs" Inherits="CamionesWeb.Rutas" %>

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
<%--    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBvI6iLQmKXOSl9TH5jzrVwZ8T0VTOzL-Y&libraries=places&callback=init" async defer></script>
    <script>
        function init() {
            // Obtenemos el ID generado por ASP.NET para el control
            var input = document.getElementById('<%= txtDireccion.ClientID %>');

            // Configuramos el autocompletado
            var autocomplete = new google.maps.places.Autocomplete(input, {
                types: ['geocode'] // Filtra para obtener direcciones geográficas
            });

            // Evento que se dispara al seleccionar una dirección
            autocomplete.addListener('place_changed', function () {
                var place = autocomplete.getPlace();
                if (!place.geometry) {
                    console.log("No se encontraron detalles para la entrada: " + place.name);
                    return;
                }
                // Aquí puedes acceder a la dirección formateada, latitud, longitud, etc.
                console.log("Dirección seleccionada: " + place.formatted_address);
                console.log("Latitud: " + place.geometry.location.lat());
                console.log("Longitud: " + place.geometry.location.lng());
            });
        }
    </script>--%>
</asp:Content>

<asp:Content ID="ContentCamiones" ContentPlaceHolderID="MainContent" runat="server">
    <%--<asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>--%>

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
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content border-0 shadow">

                                <div class="modal-header border-bottom-0 pt-4 px-4">
                                    <h5 class="modal-title fw-bold text-dark" id="modalFormularioLabel">Datos del Chofer</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>

                                <div class="modal-body px-4 pb-4">
                                    <p class="text-muted small mb-4">Complete los campos obligatorios para dar de alta al chofer en el sistema.</p>

                                    <div>
                                        <asp:HiddenField ID="hfIdRuta" runat="server" Value='<%# Eval("IdChofer") %>' />
                                    </div>
                                    <%--                                    
                                    <div class="mb-3">
                                        <label for="<%=txtApMaterno.ClientID%>" class="form-label small fw-bold text-secondary">Apellido Materno</label>
                                        <asp:TextBox ID="txtApMaterno" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Pérez"></asp:TextBox>
                                    </div>--%>

                                    <div class="mb-3">
                                        <label for="<%=txtOrigen.ClientID%>" class="form-label small fw-bold text-secondary">Origen</label>
                                        <asp:TextBox ID="txtOrigen" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Monterrey"></asp:TextBox>
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtDestino.ClientID%>" class="form-label small fw-bold text-secondary">Destino</label>
                                        <asp:TextBox ID="txtDestino" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. Veracruz"></asp:TextBox>
                                    </div>

                                    <div class="row g-3 mb-3">
                                        <div class="col-6">
                                            <label for="<%=txtFechaSalida.ClientID%>" class="form-label small fw-bold text-secondary">Fecha de Salida</label>
                                            <asp:TextBox ID="txtFechaSalida" runat="server" CssClass="form-control rounded-3" placeholder="Ej. 01/06/2026" TextMode="Date"></asp:TextBox>
                                        </div>
                                        <div class="col-6">
                                            <label for="<%=txtFechaLlegada.ClientID%>" class="form-label small fw-bold text-secondary">Fecha de Llegada</label>
                                            <asp:TextBox ID="txtFechaLlegada" runat="server" CssClass="form-control rounded-3" placeholder="Ej. 03/06/2026" TextMode="Date"></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="<%=txtDistancia.ClientID%>" class="form-label small fw-bold text-secondary">Licencia</label>
                                        <asp:TextBox ID="txtDistancia" runat="server" CssClass="form-control rounded-3 w-100 mw-100" placeholder="Ej. 280"></asp:TextBox>
                                    </div>

                                    <div class="form-check form-switch mb-2">
                                        <label for="<%=chkATiempo.ClientID%>" class="form-check-label small fw-semibold text-dark">A tiempo</label>
                                        <asp:CheckBox ID="chkATiempo" runat="server" Checked="true" />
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
                            <asp:ListItem Value="1">A tiempo</asp:ListItem>
                            <asp:ListItem Value="2">No a tiempo</asp:ListItem>
                        </asp:DropDownList>
                        <asp:LinkButton ID="btnFiltrar" runat="server"
                            CssClass="btn btn-danger rounded-pill shadow-lg" OnClick="btnFiltrar_Click">
                            <i class="bi bi-search"></i> Filtrar
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnActualizar" runat="server"
                            CssClass="btn btn-warning rounded-pill shadow-lg" OnClick="btnActualizar_Click">
                            <i class="bi bi-arrow-clockwise"></i> Actualizar
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnAgregar" runat="server"
                            CssClass="btn btn-success rounded-pill shadow-lg"
                            OnClick="btnAgregar_Click">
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
                                                <%-- <img
                                                    src="<%# Eval("UrlFoto") %>" 
                                                    onerror="this.onerror=null; this.src='https://cdn-icons-png.flaticon.com/512/149/149071.png';"
                                                    class="row-card-image"
                                                    alt="Camión" />--%>
                                                <span class='badge-floating <%# (bool)Eval("ATiempo") ? "badge-status-disponible" : "badge-status-no-disponible" %>'>
                                                    <%# (bool)Eval("ATiempo") ? "★ A tiempo" : "✕ No a tiempo" %>
                                                </span>
                                            </div>

                                            <div class="row-card-body">
                                                <div class="row-card-category"><%# Eval("Distancia") %></div>
                                                <h3 class="row-card-title"><%# Eval("Origen") %></h3>

                                                <div class="row-card-footer">
                                                    <div class="row-card-price-area">
                                                        <div class="row-card-price">
                                                            <%# Eval("Destino") %>
                                                        </div>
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
