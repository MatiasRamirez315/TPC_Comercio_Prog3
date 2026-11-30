using System;
using System.Collections.Generic;
using Dominio;
using Negocio;

namespace TPC_Comercio_Libreria
{
    public partial class Ventas : System.Web.UI.Page
    {
        private bool EsAdmin
        {
            get
            {
                return Session["Rol"] != null && Session["Rol"].ToString() == "ADMIN";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            phVentasCanceladas.Visible = EsAdmin;

            if (!IsPostBack)
            {
                lblMensaje.Visible = false;

                if (Session["MensajeExito"] != null)
                {
                    lblMensaje.Text = Session["MensajeExito"].ToString();
                    lblMensaje.Visible = true;
                    Session["MensajeExito"] = null;
                }

                cargarVentas();
            }
        }

        private void cargarVentas()
        {
            VentaNegocio negocio = new VentaNegocio();
            List<Venta> lista = negocio.listar();

            repVentas.DataSource = lista;
            repVentas.DataBind();

            msgVacio.Visible = lista.Count == 0;
        }

        protected void btnConfirmarCancelacion_Click(object sender, EventArgs e)
        {
            lblErrorCancelacion.Visible = false;

            if (!EsAdmin)
            {
                Response.Redirect("Inicio.aspx");
                return;
            }

            string motivo = txtMotivoCancelacion.Text.Trim();
            if (string.IsNullOrWhiteSpace(motivo))
            {
                mostrarErrorCancelacion("Tenés que indicar un motivo para la cancelación.");
                return;
            }
            if (motivo.Length < 5)
            {
                mostrarErrorCancelacion("El motivo es demasiado corto. Describí brevemente por qué se cancela la venta.");
                return;
            }

            int idVenta;
            if (string.IsNullOrEmpty(hdnIdVentaCancelar.Value) ||
                !int.TryParse(hdnIdVentaCancelar.Value, out idVenta))
            {
                mostrarErrorCancelacion("No se pudo identificar la venta a cancelar. Cerrá el modal e intentá de nuevo.");
                return;
            }

            try
            {
                int idUsuario = (int)Session["IDUsuario"];
                VentaNegocio negocio = new VentaNegocio();
                negocio.cancelar(idVenta, idUsuario, motivo);

                Session["MensajeExito"] = "Venta #" + idVenta + " cancelada correctamente. El stock fue restaurado.";
                Response.Redirect("Ventas.aspx");
            }
            catch (Exception ex)
            {
                mostrarErrorCancelacion("Error al cancelar: " + ex.Message);
            }
        }

        private void mostrarErrorCancelacion(string mensaje)
        {
            lblErrorCancelacion.Text = mensaje;
            lblErrorCancelacion.Visible = true;
        }
    }
}