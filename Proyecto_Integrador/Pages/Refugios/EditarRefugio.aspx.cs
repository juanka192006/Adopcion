using System;
using CapaDatos;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Refugios
{
    public partial class EditarRefugio : System.Web.UI.Page
    {
        private readonly RefugioServicio _servicio = new RefugioServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (!int.TryParse(Request.QueryString["id"], out int id))
                {
                    Response.Redirect("RefugiosFeed.aspx");
                    return;
                }

                var r = _servicio.ObtenerPorId(id);
                if (r == null)
                {
                    Response.Redirect("RefugiosFeed.aspx");
                    return;
                }

                hfId.Value = r.id_refugio.ToString();
                txtNombre.Text = r.nombre;
                txtDireccion.Text = r.direccion;
                txtTelefono.Text = r.telefono;
                txtCorreo.Text = r.correo;
                txtCapacidad.Text = r.capacidad?.ToString() ?? "";
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            if (!int.TryParse(hfId.Value, out int id))
            {
                lblMsg.Text = "ID inválido.";
                return;
            }

            int? cap = null;
            if (int.TryParse(txtCapacidad.Text.Trim(), out int c)) cap = c;

            var r = new refugios
            {
                id_refugio = id,
                nombre = txtNombre.Text.Trim(),
                direccion = txtDireccion.Text.Trim(),
                telefono = txtTelefono.Text.Trim(),
                correo = txtCorreo.Text.Trim(),
                capacidad = cap
            };

            var (ok, msg) = _servicio.Editar(r);
            lblMsg.Text = msg;

            if (ok) Response.Redirect("RefugiosFeed.aspx");
        }
    }
}
