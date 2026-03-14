using System;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Refugios
{
    public partial class RefugiosFeed : System.Web.UI.Page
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
                Cargar();
        }

        private void Cargar()
        {
            gvRefugios.DataSource = _servicio.ListarActivos();
            gvRefugios.DataBind();
        }

        protected void gvRefugios_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (!int.TryParse(e.CommandArgument.ToString(), out int id)) return;

            if (e.CommandName == "EDITAR")
            {
                Response.Redirect("EditarRefugio.aspx?id=" + id);
                return;
            }

            if (e.CommandName == "ELIMINAR")
            {
                var (ok, msg) = _servicio.EliminarLogico(id);
                lblMsg.Text = msg;
                Cargar();
            }
        }
    }
}
