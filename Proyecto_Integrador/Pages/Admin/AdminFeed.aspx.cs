using CapaDatos;
using CapaNegocio.Servicios;
using System;

namespace Proyecto_Integrador.Pages.Admin
{
    public partial class AdminFeed : System.Web.UI.Page
    {
        private readonly UsuarioServicio _servicio = new UsuarioServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Seguridad (si ya lo controlas en AdminMaster, esto es opcional,
            // pero lo dejamos por doble seguridad)
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarUsuarios();
            }
        }

        private void CargarUsuarios()
        {
            gvUsuarios.DataSource = _servicio.ListarUsuariosActivos();
            gvUsuarios.DataBind();
        }

        protected void btnCrearNuevo_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Account/Register.aspx");
        }

        protected void gvUsuarios_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (!int.TryParse(e.CommandArgument?.ToString(), out int id))
                return;

            if (e.CommandName == "EDITAR")
            {
                Response.Redirect("~/Pages/Admin/EditarUsuario.aspx?id=" + id);
                return;
            }

            if (e.CommandName == "ELIMINAR")
            {
                var (ok, msg) = _servicio.DesactivarUsuario(id);
                lblMsg.Text = msg;
                CargarUsuarios();
            }
        }
    }
}
