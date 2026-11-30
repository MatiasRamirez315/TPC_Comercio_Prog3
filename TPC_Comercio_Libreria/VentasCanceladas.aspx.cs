using System;
using System.Collections.Generic;
using Dominio;
using Negocio;

namespace TPC_Comercio_Libreria
{
    public partial class VentasCanceladas : PaginaSoloAdmin
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                cargarCanceladas();
            }
        }

        private void cargarCanceladas()
        {
            var lista = new List<CancelacionVenta>();
            var datos = new AccesoDatos.AccesoDatos();

            try
            {
                datos.setearProcedimiento("SP_ListarVentasCanceladas");
                datos.setearParametro("@top", 100);
                datos.ejecutarLectura();

                while (datos.Lector.Read())
                {
                    lista.Add(new CancelacionVenta
                    {
                        IDCancelacion = (int)datos.Lector["id_cancelacion"],
                        FechaCancelacion = (DateTime)datos.Lector["fecha_cancelacion"],
                        IDVenta = (int)datos.Lector["id_venta"],
                        FechaVenta = (DateTime)datos.Lector["fecha_venta"],
                        Cliente = datos.Lector["cliente"].ToString(),
                        VendedorOriginal = datos.Lector["vendedor_original"].ToString(),
                        TotalAfectado = (decimal)datos.Lector["total_afectado"],
                        Motivo = datos.Lector["motivo"].ToString(),
                        CanceladaPor = datos.Lector["cancelada_por"].ToString()
                    });
                }
            }
            finally
            {
                datos.cerrarConexion();
            }

            repCanceladas.DataSource = lista;
            repCanceladas.DataBind();

            msgVacio.Visible = lista.Count == 0;
        }
    }

    public class CancelacionVenta
    {
        public int IDCancelacion { get; set; }
        public DateTime FechaCancelacion { get; set; }
        public int IDVenta { get; set; }
        public DateTime FechaVenta { get; set; }
        public string Cliente { get; set; }
        public string VendedorOriginal { get; set; }
        public decimal TotalAfectado { get; set; }
        public string Motivo { get; set; }
        public string CanceladaPor { get; set; }
    }
}