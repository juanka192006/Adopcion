using System;
using CapaDatos;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Refugios
{
    public partial class CrearRefugio : System.Web.UI.Page
    {
        private readonly RefugioServicio _servicio = new RefugioServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            int? cap = null;
            if (int.TryParse(txtCapacidad.Text.Trim(), out int c)) cap = c;

            var r = new refugios
            {
                nombre = txtNombre.Text.Trim(),
                direccion = txtDireccion.Text.Trim(),
                telefono = txtTelefono.Text.Trim(),
                correo = txtCorreo.Text.Trim(),
                capacidad = cap
            };

            var (ok, msg) = _servicio.Crear(r);
            lblMsg.Text = msg;

            if (ok) Response.Redirect("RefugiosFeed.aspx");
        }
    }
}
