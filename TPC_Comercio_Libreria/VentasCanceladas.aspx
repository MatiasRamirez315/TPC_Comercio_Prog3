<%@ Page Title="Ventas canceladas - Librería Escolar" Language="C#" MasterPageFile="~/MiMaster.master" AutoEventWireup="true" CodeBehind="VentasCanceladas.aspx.cs" Inherits="TPC_Comercio_Libreria.VentasCanceladas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="page-header">
        <div>
            <h1>Ventas canceladas</h1>
            <p>Historial de ventas anuladas con su motivo y responsable</p>
        </div>
        <a href="Ventas.aspx" class="btn btn-outline-secondary">← Volver a ventas</a>
    </div>

    <div class="alert alert-info">
        Solo se muestran las <b>últimas 100 cancelaciones</b>
    </div>

    <div class="page-card">

        <div class="page-toolbar">
            <input type="text" class="form-control search-input" id="txtBuscar"
                   placeholder="Buscar por cliente, vendedor, motivo..." />
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>Fecha cancelación</th>
                        <th>Venta #</th>
                        <th>Cliente</th>
                        <th>Vendedor original</th>
                        <th class="text-end">Total</th>
                        <th>Motivo</th>
                        <th>Cancelada por</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="repCanceladas" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("FechaCancelacion", "{0:dd/MM/yyyy HH:mm}") %></td>
                                <td>#<%# Eval("IDVenta") %></td>
                                <td><%# Eval("Cliente") %></td>
                                <td><%# Eval("VendedorOriginal") %></td>
                                <td class="text-end">$ <%# Eval("TotalAfectado", "{0:N2}") %></td>
                                <td><%# Eval("Motivo") %></td>
                                <td><%# Eval("CanceladaPor") %></td>
                                <td class="text-center">
                                    <a href='<%# "VentaDetalle.aspx?id=" + Eval("IDVenta") %>'
                                       class="btn btn-sm btn-outline-secondary">Ver detalle</a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <div class="text-center text-muted mt-3" id="msgVacio" runat="server" visible="false">
            No hay ventas canceladas registradas.
        </div>

    </div>

</asp:Content>