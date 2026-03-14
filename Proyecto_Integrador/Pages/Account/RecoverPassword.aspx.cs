    using System;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Account
{
    public partial class RecoverPassword : System.Web.UI.Page
    {
        protected void btnSend_Click(object sender, EventArgs e)
        {
            lblMsg.CssClass = "block text-sm mb-3 text-red-600";
            lblMsg.Text = "";

            var input = (txtUser.Text ?? "").Trim();
            if (string.IsNullOrWhiteSpace(input))
            {
                lblMsg.Text = "Ingresa tu correo o tu cédula.";
                return;
            }

            var servicio = new UsuarioServicio();
            var (ok, msg) = servicio.RecuperarContrasenaConTemporal(input);

            // Mensaje “no enumeración”: siempre similar (seguridad)
            lblMsg.CssClass = "block text-sm mb-3 text-green-700";
            lblMsg.Text = "Si la cuenta existe, se envió una contraseña temporal al correo registrado.";

            // Si quieres ver el error solo para ti (debug), descomenta:
            // if (!ok) { lblMsg.CssClass="block text-sm mb-3 text-red-600"; lblMsg.Text = msg; }
        }
    }
}
