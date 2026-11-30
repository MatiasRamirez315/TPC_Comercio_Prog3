<%@ Page Title="Ventas - Librería Escolar" Language="C#" MasterPageFile="~/MiMaster.master" AutoEventWireup="true" CodeBehind="Ventas.aspx.cs" Inherits="TPC_Comercio_Libreria.Ventas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="page-header">
        <div>
            <h1>Ventas</h1>
            <p>Historial de ventas registradas</p>
        </div>
        <div class="d-flex gap-2">
            <asp:PlaceHolder ID="phVentasCanceladas" runat="server">
                <a href="VentasCanceladas.aspx" class="btn btn-outline-danger">
                    Ver ventas canceladas
                </a>
            </asp:PlaceHolder>
            <a href="VentaForm.aspx" class="btn btn-primary">+ Nueva venta</a>
        </div>
    </div>

    <asp:Label ID="lblMensaje" runat="server"
               CssClass="alert alert-success d-block mb-3"
               Visible="false" />

    <div class="page-card">

        <div class="page-toolbar">
            <input type="text" class="form-control search-input" id="txtBuscar"
                   placeholder="Buscar por cliente o vendedor..." />
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>N° Venta</th>
                        <th>Fecha</th>
                        <th>Cliente</th>
                        <th>Vendedor</th>
                        <th>Método Pago</th>
                        <th class="text-end">Total</th>
                        <th class="text-center">Estado</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="repVentas" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>#<%# Eval("IDVenta") %></td>
                                <td><%# Eval("Fecha", "{0:dd/MM/yyyy HH:mm}") %></td>
                                <td><%# Eval("ClienteNombre") %></td>
                                <td><%# Eval("VendedorNombre") %></td>
                                <td><%# Eval("MetodoPago") %></td>
                                <td class="text-end">$ <%# Eval("Total", "{0:N2}") %></td>
                                <td class="text-center">
                                    <%# Eval("Estado").ToString() == "CONFIRMADA"
                                        ? "<span class='badge bg-success'>Confirmada</span>"
                                        : "<span class='badge bg-secondary'>Cancelada</span>" %>
                                </td>
                                  <td class="text-center">
                                        <a href='<%# "VentaDetalle.aspx?id=" + Eval("IDVenta") %>'
                                           class="btn btn-sm btn-outline-secondary me-1">Ver detalle</a>

                                      <asp:PlaceHolder runat="server"
                                          Visible='<%# Session["Rol"] != null 
                                                    && Session["Rol"].ToString() == "ADMIN"
                                                    && Eval("Estado").ToString() == "CONFIRMADA" %>'>
                                        <button type="button" class="btn btn-sm btn-outline-danger"
                                                data-bs-toggle="modal" data-bs-target="#modalCancelarVenta"
                                                data-id-venta='<%# Eval("IDVenta") %>'
                                                data-numero-venta='<%# Eval("IDVenta") %>'>
                                            Cancelar
                                        </button>
                                    </asp:PlaceHolder>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <div class="text-center text-muted mt-3" id="msgVacio" runat="server" visible="false">
            No hay ventas registradas todavía.
        </div>

    </div>

    <!-- ============================================================
     MODAL: Cancelar venta
     ============================================================ -->
<div class="modal fade" id="modalCancelarVenta" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Cancelar venta #<asp:Label ID="lblNumeroVentaCancelar" runat="server" /></h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-warning">
                    <b>Atención:</b> al cancelar la venta se restaurará el stock de los productos y quedará registrada la cancelación con tu usuario y el motivo.
                </div>

                <asp:HiddenField ID="hdnIdVentaCancelar" runat="server" />

                <label class="form-label">Motivo de la cancelación <span class="text-danger">*</span></label>
                <asp:TextBox ID="txtMotivoCancelacion" runat="server"
                             CssClass="form-control"
                             TextMode="MultiLine" Rows="3"
                             MaxLength="300"
                             placeholder="Ej: Cliente se arrepintió, error de carga, producto defectuoso..." />
                <small class="text-muted">Este motivo queda registrado en la auditoría junto con tu usuario y la fecha.</small>

                <asp:Label ID="lblErrorCancelacion" runat="server"
                           CssClass="text-danger d-block mt-2"
                           Visible="false" />
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Volver</button>
                <asp:Button ID="btnConfirmarCancelacion" runat="server"
                            Text="Confirmar cancelación"
                            CssClass="btn btn-danger"
                            OnClientClick="return validarMotivoCancelacion();"
                            OnClick="btnConfirmarCancelacion_Click" />
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        var modal = document.getElementById('modalCancelarVenta');
        if (!modal) return;

        // Cuando se abre el modal, cargar los datos de la venta seleccionada
        modal.addEventListener('show.bs.modal', function (event) {
            var button = event.relatedTarget;
            if (!button) return;

            var idVenta = button.getAttribute('data-id-venta');
            var numeroVenta = button.getAttribute('data-numero-venta');

            document.getElementById('<%= hdnIdVentaCancelar.ClientID %>').value = idVenta;
            document.getElementById('<%= lblNumeroVentaCancelar.ClientID %>').textContent = numeroVenta;
            document.getElementById('<%= txtMotivoCancelacion.ClientID %>').value = '';
            document.getElementById('<%= lblErrorCancelacion.ClientID %>').style.display = 'none';
        });
    });

    // Validación previa al postback: el motivo tiene que tener al menos 5 caracteres
    function validarMotivoCancelacion() {
        var motivo = document.getElementById('<%= txtMotivoCancelacion.ClientID %>').value.trim();
        var label = document.getElementById('<%= lblErrorCancelacion.ClientID %>');

        if (motivo.length < 5) {
            label.textContent = 'El motivo debe tener al menos 5 caracteres.';
            label.style.display = 'block';
            return false;  
        }

        return true;
    }
</script>

</asp:Content>