using Dominio;
using Negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static System.Net.WebRequestMethods;


namespace TPC_Comercio_Libreria
{
    public partial class CompraForm : System.Web.UI.Page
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
            phNuevoProducto.Visible = EsAdmin;

            if (!IsPostBack)
            {
                try
                {


                    CargarProveedores();

                    PrecargarNuevoIngreso();


                    //CargarDatosProducto();

                }
                catch (Exception ex)
                {

                    throw ex;
                }
            }
        }

        private void PrecargarNuevoIngreso()
        {
            if (Session["PrecargaCompra_IDProducto"] == null)
            {
                return;
            }

            if (Session["PrecargaCompra_IDProveedor"] != null &&
                ddlProveedor.Items.FindByValue(Session["PrecargaCompra_IDProveedor"].ToString()) != null)
            {
                ddlProveedor.SelectedValue = Session["PrecargaCompra_IDProveedor"].ToString();
            }

            CargarCategoriaXProveedor();

            if (Session["PrecargaCompra_IDCategoria"] != null &&
               ddlCategoria.Items.FindByValue(Session["PrecargaCompra_IDCategoria"].ToString()) != null)
            {
                ddlCategoria.SelectedValue = Session["PrecargaCompra_IDCategoria"].ToString();
            }

            CargarProductoXCategoria();

            string idProdStr = Session["PrecargaCompra_IDProducto"].ToString();

            if (ddlProducto.Items.FindByValue(idProdStr) != null && int.TryParse(idProdStr, out int idProd))
            {
                ddlProducto.SelectedValue = idProdStr;
                MostrarImagenProducto(idProd);
                CargarDatosProducto();
                InfoNuestra();
            }

            if (Session["PrecargaCompra_PrecioUnitario"] != null &&
                 !string.IsNullOrWhiteSpace(Session["PrecargaCompra_PrecioUnitario"].ToString()))
            {
                txtPrecioCompraUltimo.Text = Session["PrecargaCompra_PrecioUnitario"].ToString();
            }

            LimpiarSesionPrecargaCompra();
        }

        private void LimpiarSesionPrecargaCompra()
        {
            Session.Remove("PrecargaCompra_IDProducto");
            Session.Remove("PrecargaCompra_IDProveedor");
            Session.Remove("PrecargaCompra_IDCategoria");
            Session.Remove("PrecargaCompra_IDMarca");
            Session.Remove("PrecargaCompra_IDTipo");
            Session.Remove("PrecargaCompra_PrecioUnitario");
            Session.Remove("PrecargaCompra_Nombre");
            Session.Remove("PrecargaCompra_Codigo");
        }

        private void CargarDatosProducto()
        {
            int idProd = int.Parse(ddlProducto.SelectedValue);

            ProductoNegocio negocio = new ProductoNegocio();
            List<Producto> lista = negocio.Listar();

            foreach (Producto prod in lista)
            {
                if (prod.IDProducto == idProd)
                {
                    txtPrecioCompraUltimo.Text = prod.PrecioCompraUltimo.ToString();
                    txtPorcentajeGanancia.Text = prod.PorcentajeGanancia.ToString();
                    break;
                }
            }

        }
        private void CargarProveedores()
        {
            ProveedorNegocio negocioProv = new ProveedorNegocio();
            ddlProveedor.DataSource = negocioProv.listar();
            ddlProveedor.DataTextField = "Nombre";
            ddlProveedor.DataValueField = "IDProveedor";
            ddlProveedor.DataBind();

        }

        protected void ddlProveedor_SelectedIndexChanged(object sender, EventArgs e)
        {
            CargarCategoriaXProveedor();

        }

        private void CargarProductoXCategoria()
        {
            int idCategoria = int.Parse(ddlCategoria.SelectedValue);


            ProductoNegocio negocioProd = new ProductoNegocio();
            List<Producto> listaCompleta = negocioProd.Listar();
            List<Producto> listaFiltro = new List<Producto>();

            foreach (Producto prod in listaCompleta)
            {
                if (prod.Categoria.IDCategoria == idCategoria)
                {
                    listaFiltro.Add(prod);

                }

            }

            ddlProducto.DataSource = listaFiltro;
            ddlProducto.DataTextField = "Nombre";
            ddlProducto.DataValueField = "IDProducto";
            ddlProducto.DataBind();


        }


        private void InfoNuestra()
        {
            lblInfoProducto.Text = "Seleccioná un producto para ver el precio y el stock.";

            if (string.IsNullOrWhiteSpace(ddlProducto.SelectedValue))
            {
                return;
            }

            int idProd = int.Parse(ddlProducto.SelectedValue);

            ProductoNegocio negocio = new ProductoNegocio();
            List<Producto> lista = negocio.Listar();

            foreach (Producto prod in lista)
            {
                if (prod.IDProducto == idProd)
                {
                    if (prod.PorcentajeGanancia <= 0)
                    {
                          lblInfoProducto.Text = "No tenemos precio de venta" + " · No tenemos stock actual " ;
                    }
                    else
                    {
                        decimal NuestroPrecio = prod.PrecioCompraUltimo + (prod.PrecioCompraUltimo * prod.PorcentajeGanancia / 100);
                        decimal prueba = prod.StockActual;
                        lblInfoProducto.Text = "Precio de venta: $" + NuestroPrecio.ToString("0.00") + " · Stock actual: " + prod.StockActual;
                        break;

                    }
                }
            }
        }

        protected void ddlCategoria_SelectedIndexChanged(object sender, EventArgs e)
        {
            CargarProductoXCategoria();

        }

        public void MostrarImagenProducto(int idProd)
        {
            ProductoNegocio negocio = new ProductoNegocio();
            List<Producto> lista = negocio.Listar();
            Producto prod = null;

            foreach (var item in lista)
            {
                if (item.IDProducto == idProd)
                {
                    prod = item;
                    break;
                }
            }

            if (prod != null)
            {
                ImagenNegocio imagenNegocio = new ImagenNegocio();
                prod.Imagenes = imagenNegocio.ListarPorProducto(prod.IDProducto);

                if (prod.Imagenes != null && prod.Imagenes.Count > 0 && !string.IsNullOrWhiteSpace(prod.Imagenes[0].URLImagen))
                {
                    imgProducto.ImageUrl = prod.Imagenes[0].URLImagen;
                    return;
                }
            }

            imgProducto.ImageUrl = "https://imgs.search.brave.com/LWzCp47VF1oqbGPjTQqr24T6dW99TfZnfzhc-e6Hknk/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdDMu/ZGVwb3NpdHBob3Rv/cy5jb20vMjM1OTQ5/MjIvMzE4MjIvdi80/NTAvZGVwb3NpdHBo/b3Rvc18zMTgyMjEz/Njgtc3RvY2staWxs/dXN0cmF0aW9uLW1p/c3NpbmctcGljdHVy/ZS1wYWdlLWZvci13/ZWJzaXRlLmpwZw";

        }
        public void ddlProducto_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrWhiteSpace(ddlProducto.SelectedValue))
            {

                int idProd = int.Parse(ddlProducto.SelectedValue);
                MostrarImagenProducto(idProd);
                CargarDatosProducto();
                InfoNuestra();
            }

        }

        public void txtCantidad_TextChanged(object sender, EventArgs e)
        {
            PrecioxCantidad();
        }

        public void PrecioxCantidad()
        {
            lblTotal.Text = "";

            if (string.IsNullOrWhiteSpace(ddlProducto.SelectedValue))
            {
                return;
            }
            if (txtCantidad.Text == "" || int.Parse(txtCantidad.Text) < 0)
            {
                return;
            }


            int idProd = int.Parse(ddlProducto.SelectedValue);

            ProductoNegocio negocio = new ProductoNegocio();
            List<Producto> lista = negocio.Listar();

            foreach (Producto prod in lista)
            {
                if (prod.IDProducto == idProd)
                {
                    decimal Total = prod.PrecioCompraUltimo * decimal.Parse(txtCantidad.Text);
                    int CantTot = prod.StockActual + int.Parse(txtCantidad.Text);
                    lblTotal.Text = "Total de compra: $" + Total.ToString("0.00") + " · Cantidad final: " + CantTot;
                    break;
                }
            }
        }

        public void CargarCategoriaXProveedor()
        {
            ddlCategoria.DataSource = null;
            ddlCategoria.DataBind();

            if (!int.TryParse(ddlProveedor.SelectedValue, out int idProveedor) || idProveedor <= 0)
            {
                return;
            }

            CategoriaNegocio negocio = new CategoriaNegocio();
            List<Categoria> lista = negocio.ListarCategoriaXProveedor(idProveedor);

            if (lista == null || lista.Count == 0)
            {
                lista = negocio.listar();
            }

            ddlCategoria.DataSource = lista;
            ddlCategoria.DataTextField = "Descripcion";
            ddlCategoria.DataValueField = "IDCategoria";
            ddlCategoria.DataBind();

            CargarProductoXCategoria();
        }

        public void btnRegistrar_Click(object sender, EventArgs e)
        {
            lblError.Text = "";

            string TipoFactura = ddlTipoFactura.SelectedValue;
            if (string.IsNullOrWhiteSpace(TipoFactura))
            {
                lblError.Text = "Seleccione el tipo de factura (A,B,C)";
                lblError.Visible = true;
                return;
            }

            string numeroFactura = txtNumeroFactura.Text.Trim();
            if (string.IsNullOrWhiteSpace(numeroFactura))
            {
                lblError.Text = "ingrese un numero de facutra";
                lblError.Visible = true;
                return;
            }

            if (string.IsNullOrWhiteSpace(ddlProducto.SelectedValue) || string.IsNullOrWhiteSpace(ddlProveedor.SelectedValue))
            {
                lblError.Text = "por favor seleccione un producto y un proveedor";
                lblError.Visible = true;
                return;
            }

            if (!int.TryParse(txtCantidad.Text, out int cantidad) || cantidad <= 0)
            {
                lblError.Text = "Ingrese una cantidad mayor a 0";
                lblError.Visible = true;
                return;
            }

            if (!decimal.TryParse(txtPrecioCompraUltimo.Text, out decimal precio) || precio <= 0)
            {
                lblError.Text = "Ingrese un precio mayor a 0";
                lblError.Visible = true;
                return;
            }

            decimal porcentajeGanancia = 30m;
            if (!string.IsNullOrWhiteSpace(txtPorcentajeGanancia.Text))
            {
                string PorcGanancia = txtPorcentajeGanancia.Text.Trim().Replace('.', ',');
                if (!decimal.TryParse(PorcGanancia, out porcentajeGanancia) || porcentajeGanancia < 0)
                {
                    lblError.Text = "ingrese un porcentaje valido";
                    lblError.Visible = true;
                    return;
                }
            }

            if(!DateTime.TryParse(txtFechaRemito.Text, out DateTime FechaRemito))
            {
                lblError.Text = "Ingrese una fecha de remito valida";
                lblError.Visible = true;
                return;
            }

            if (FechaRemito > DateTime.Today)
            {
                lblError.Text = "La fecha del comprobante no puede ser futura";
                lblError.Visible = true;
                return;
            }

            int idProducto = int.Parse(ddlProducto.SelectedValue);
            int idProveedor = int.Parse(ddlProveedor.SelectedValue);

            Compra compra = new Compra();
            
            compra.IDProveedor = new Proveedor { IDProveedor = idProveedor };

            int idUsuario = Convert.ToInt32(Session["IDUsuario"]);

            UsuarioNegocio negocioUsuario = new UsuarioNegocio();
            Usuario usuarioCompra = negocioUsuario.listarPorId(idUsuario);

            compra.IDUsuario = usuarioCompra;
            compra.TipoFactura = char.Parse(TipoFactura);
            compra.Fecha = FechaRemito;
            compra.NumeroFactura = numeroFactura;
            compra.Total = cantidad * precio;

            CompraNegocio negocioCompra = new CompraNegocio();
            int idCompra = negocioCompra.AgregarCompra(compra);

            if (idCompra > 0)
            {
                Dominio.CompraDetalle detalle = new Dominio.CompraDetalle();
                detalle.IDCompra = idCompra;
                detalle.IDCompraDetalle = idCompra;
                detalle.IDProducto = idProducto;
                detalle.Cantidad = cantidad;
                detalle.PrecioCompra = precio;
                detalle.Subtotal = compra.Total;

                negocioCompra.AgregarDetalleCompra(detalle);

                ProductoNegocio negocioProducto = new ProductoNegocio();
                negocioProducto.SumarStock(idProducto, cantidad);
                negocioProducto.ActualizarPrecio(idProducto, precio, porcentajeGanancia);


                ProveedorNegocio negocioProveedor = new ProveedorNegocio();
                negocioProveedor.AsociarProductoProveedor(idProducto, idProveedor);
            }

            ddlTipoFactura.SelectedIndex = 0;
            txtNumeroFactura.Text = "";
            txtCantidad.Text = "";
            txtPrecioCompraUltimo.Text = "";
            txtPorcentajeGanancia.Text = "";
            txtFechaRemito.Text = "";

            Response.Redirect("Compras.aspx");
        }
    }
}