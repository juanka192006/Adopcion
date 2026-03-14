using System;
using System.Web.Security;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Account
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            var servicio = new UsuarioServicio();
            var (ok, msg, user) = servicio.Login(txtUser.Text, txtPass.Text);

            if (!ok)
            {
                lblMsg.Text = msg;
                return;
            }

            // ✅ Mantener sesión
            bool remember = chkRemember.Checked;
            FormsAuthentication.SetAuthCookie(user.Correo, remember);

            Session["IdUsuario"] = user.IdUsuario;
            Session["Nombre"] = user.NombreCompleto;
            Session["Rol"] = user.Rol;
            Session["Correo"] = user.Correo;

            // ✅ Si es ADMIN -> Feed de administrador
            if (!string.IsNullOrWhiteSpace(user.Rol) && user.Rol.ToUpper() == "ADMIN")
            {
                Response.Redirect("~/Pages/Admin/AdminDashboard.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            
            // ✅ Si es Representante de Refugio -> Dashboard propio (Rep_inicio)
            if (!string.IsNullOrWhiteSpace(user.Rol) && user.Rol.ToUpper() == "REPRESENTANTESREFUGIOS")
            {
                Response.Redirect("~/Pages/Representates/Rep_inicio.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            Response.Redirect("~/Pages/User/UserFeed.aspx");


            lblMsg.CssClass = "block text-sm mb-2 text-green-700";
            lblMsg.Text = "Login correcto ✅. El feed de usuarios aún está en construcción.";
        }
    }
}
