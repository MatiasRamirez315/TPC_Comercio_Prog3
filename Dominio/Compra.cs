using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Dominio
{ 
    public class Compra
    {
        public int IDCompra { get; set; }
        public Proveedor IDProveedor { get; set; }
        public string NombreProveedor { get; set; }
        public Usuario IDUsuario { get; set; }
        public DateTime Fecha { get; set; }
        public DateTime FechaRemito { get; set; }
        public char TipoFactura { get; set; }
        public string NumeroFactura { get; set; }
        public decimal Total { get; set; }
        public bool Estado { get; set; }

    }
}
