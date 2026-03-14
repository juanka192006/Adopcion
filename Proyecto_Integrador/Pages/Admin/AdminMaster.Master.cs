using System;
using System.Web.Security;

namespace Proyecto_Integrador.Pages.Admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Seguridad: solo ADMIN
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string nombre = (Session["Nombre"] ?? "").ToString();
                string apellido = (Session["Apellido"] ?? "").ToString();

                lblNombre.Text = $"{nombre} {apellido}".Trim();
                if (string.IsNullOrEmpty(lblNombre.Text)) 
                {
                    lblNombre.Text = "Administrador";
                }

                // Iniciales y Foto
                string init = "A";
                if (!string.IsNullOrEmpty(nombre)) init = nombre[0].ToString();

                try
                {
                    int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                    var usuarioEntity = new CapaNegocio.Servicios.UsuarioServicio().ObtenerPorId(idUsuario);

                    if (usuarioEntity != null && !string.IsNullOrEmpty(usuarioEntity.foto_url))
                    {
                        string resolvedUrl = ResolveUrl(usuarioEntity.foto_url);
                        litInitial.Text = $"<img src='{resolvedUrl}' alt='Perfil' class='w-full h-full object-cover' />";
                    }
                    else
                    {
                        litInitial.Text = init.ToUpper();
                    }
                }
                catch
                {
                    litInitial.Text = init.ToUpper();
                }

                MarcarActivo();
            }
        }

        private void MarcarActivo()
        {
            string path = (Request.AppRelativeCurrentExecutionFilePath ?? "").ToLower();

            string activo = "sidebar-item-active flex items-center gap-3 px-4 py-3";
            string normal = "sidebar-item flex items-center gap-3 px-4 py-3";

            lnkDashboard.Attributes["class"] = path.Contains("/admindashboard.aspx") ? activo : normal;
            lnkUsuarios.Attributes["class"] = path.Contains("/adminfeed.aspx") ? activo : normal;
            lnkMascotasAdmin.Attributes["class"] = path.Contains("/mascotasfeed.aspx") ? activo : normal;
            lnkRefugios.Attributes["class"] = path.Contains("/refugiosfeed.aspx") ? activo : normal;
            lnkSolicitudesAdmin.Attributes["class"] = path.Contains("/solicit_adop_admi.aspx") ? activo : normal;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Response.Redirect("~/Pages/Account/Login.aspx");
        }
    }
}
