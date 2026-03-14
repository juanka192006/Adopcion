using System;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Admin
{
    public partial class EditarUsuario : System.Web.UI.Page
    {
        private readonly UsuarioServicio _servicio = new UsuarioServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Solo ADMIN
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Validar querystring
                var idStr = Request.QueryString["id"];
                if (string.IsNullOrWhiteSpace(idStr) || !int.TryParse(idStr, out int id))
                {
                    Response.Redirect("AdminFeed.aspx");
                    return;
                }

                CargarUsuario(id);
            }
        }

        private void CargarUsuario(int id)
        {
            var u = _servicio.ObtenerUsuario(id);
            if (u == null)
            {
                lblMsg.Text = "Usuario no encontrado.";
                return;
            }

            hfIdUsuario.Value = u.id_usuario.ToString();
            txtCedula.Text = u.cedula;
            txtNombre.Text = u.nombre;
            txtApellido.Text = u.apellido;
            txtCorreo.Text = u.correo;
            txtTelefono.Text = u.telefono;

            // Seleccionar rol
            if (!string.IsNullOrWhiteSpace(u.rol) && ddlRol.Items.FindByValue(u.rol) != null)
                ddlRol.SelectedValue = u.rol;
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            if (!int.TryParse(hfIdUsuario.Value, out int id))
            {
                lblMsg.Text = "ID inválido.";
                return;
            }

            var (ok, msg) = _servicio.ActualizarUsuario(
                id,
                txtCedula.Text.Trim(),
                txtNombre.Text.Trim(),
                txtApellido.Text.Trim(),
                txtCorreo.Text.Trim(),
                txtTelefono.Text.Trim(),
                ddlRol.SelectedValue
            );

            if (!ok)
            {
                lblMsg.Text = msg;
                return;
            }

            // ✅ Volver al feed
            Response.Redirect("AdminFeed.aspx");
        }
    }
}
