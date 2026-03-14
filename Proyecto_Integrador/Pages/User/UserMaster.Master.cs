using System;
using System.Web.Security;
using System.Web.UI.HtmlControls;

namespace Proyecto_Integrador.Pages.User
{
    public partial class UserMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Seguridad básica: si no hay sesión, fuera
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string nombre = (Session["Nombre"] ?? "").ToString();
                string apellido = (Session["Apellido"] ?? "").ToString();

                lblNombre.Text = $"{nombre} {apellido}".Trim();
                lblRol.Text = (Session["Rol"] ?? "").ToString();

                // Iniciales y Foto
                string init = "";
                if (!string.IsNullOrEmpty(nombre)) init += nombre[0];
                if (!string.IsNullOrEmpty(apellido)) init += apellido[0];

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

                // Marcar activo el link en sidebar
                MarcarActivo();
            }
        }

        private void MarcarActivo()
        {
            string path = (Request.AppRelativeCurrentExecutionFilePath ?? "").ToLower();

            // Clases
            string activo = "sidebar-item-active flex items-center gap-3 px-4 py-3";
            string normal = "sidebar-item flex items-center gap-3 px-4 py-3";

            // Links
            lnkMascotas.Attributes["class"] = path.Contains("/userfeed.aspx") ? activo : normal;
            lnkFavoritos.Attributes["class"] = path.Contains("/favoritos.aspx") ? activo : normal;
            lnkMisSolicitudes.Attributes["class"] = path.Contains("/mis_solicitudes.aspx") ? activo : normal;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Response.Redirect("~/Pages/Account/Login.aspx");
        }
    }
}
