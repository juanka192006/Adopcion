using System;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Mascotas
{
    public partial class MascotasFeed : System.Web.UI.Page
    {
        private readonly MascotaServicio _servicio = new MascotaServicio();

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
                Cargar();
            }
        }

        private void Cargar()
        {
            gvMascotas.DataSource = _servicio.ListarMascotasActivas();
            gvMascotas.DataBind();
        }

        protected void btnCrearMascota_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Mascotas/CrearMascota.aspx");
        }

        protected void gvMascotas_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (!int.TryParse(e.CommandArgument?.ToString(), out int id))
                return;

            if (e.CommandName == "EDITAR")
            {
                Response.Redirect("~/Pages/Mascotas/EditarMascota.aspx?id=" + id);
                return;
            }

            if (e.CommandName == "ELIMINAR")
            {
                var (ok, msg) = _servicio.EliminarLogico(id);
                lblMsg.Text = msg;
                Cargar();
                return;
            }

            if (e.CommandName == "VACUNAS")
            {
                Response.Redirect("~/Pages/Mascotas/VacunasMascota.aspx?id=" + id);
                return;
            }
        }


    }
}
