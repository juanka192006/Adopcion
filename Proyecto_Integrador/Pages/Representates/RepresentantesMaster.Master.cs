using System;
using System.Web.Security;

namespace Proyecto_Integrador.Pages.Representates
{
    public partial class RepresentantesMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string nombre = (Session["Nombre"] ?? "").ToString();
                string apellido = (Session["Apellido"] ?? "").ToString();

                litUserName.Text = $"{nombre} {apellido}".Trim();
                if (string.IsNullOrEmpty(litUserName.Text)) 
                {
                    litUserName.Text = "Representante";
                }

                // Iniciales y Foto
                string init = "R";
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

            lnkEstadisticas.Attributes["class"] = path.Contains("/rep_inicio.aspx") ? activo : normal;
            lnkMascotasRep.Attributes["class"] = path.Contains("/manejo_mascotas_rep.aspx") ? activo : normal;
            lnkSolicitudes.Attributes["class"] = path.Contains("/solicit_adop_rep.aspx") ? activo : normal;
            lnkSeguimiento.Attributes["class"] = path.Contains("/seguimiento.aspx") ? activo : normal;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Pages/Account/Login.aspx");
        }
    }
}