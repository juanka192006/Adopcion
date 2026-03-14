using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_Integrador.Pages.User
{
    public partial class MiPerfil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarDatosUsuario();
            }
        }

        private void CargarDatosUsuario()
        {
            // Verificamos si hay sesión
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
            var servicio = new CapaNegocio.Servicios.UsuarioServicio();
            var usuario = servicio.ObtenerUsuario(idUsuario);

            if (usuario != null)
            {
                txtNombre.Text = usuario.nombre;
                txtApellido.Text = usuario.apellido;
                txtCorreo.Text = usuario.correo;
                txtTelefono.Text = usuario.telefono;
                txtDireccion.Text = usuario.direccion;

                // Load existing photo or default
                if (!string.IsNullOrEmpty(usuario.foto_url))
                {
                    imgPerfil.ImageUrl = usuario.foto_url;
                }
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            lblMsg.Visible = false;

            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            int idUsuario = Convert.ToInt32(Session["IdUsuario"]);

            // Validar contraseñas si el usuario decide cambiarla
            string nuevaPass = txtPassword.Text;
            if (!string.IsNullOrEmpty(nuevaPass))
            {
                if (nuevaPass != txtConfirmarPass.Text)
                {
                    MostrarMensaje("Las contraseñas no coinciden.", false);
                    return;
                }
                if (nuevaPass.Length < 6)
                {
                    MostrarMensaje("La nueva contraseña debe tener al menos 6 caracteres.", false);
                    return;
                }
            }

            // Manejar foto
            string fotoUrl = null;
            if (fuFotoPerfil.HasFile)
            {
                try
                {
                    string extension = System.IO.Path.GetExtension(fuFotoPerfil.FileName).ToLower();
                    if (extension == ".jpg" || extension == ".jpeg" || extension == ".png")
                    {
                        string fileName = Guid.NewGuid().ToString() + extension;
                        string folderPath = Server.MapPath("~/Uploads/Perfiles/");
                        if (!System.IO.Directory.Exists(folderPath))
                        {
                            System.IO.Directory.CreateDirectory(folderPath);
                        }
                        fuFotoPerfil.SaveAs(folderPath + fileName);
                        fotoUrl = "~/Uploads/Perfiles/" + fileName;
                        
                        // Update UI immediately
                        imgPerfil.ImageUrl = fotoUrl;
                    }
                    else
                    {
                        MostrarMensaje("Formato de imagen no válido. Usa JPG o PNG.", false);
                        return;
                    }
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al subir la imagen: " + ex.Message, false);
                    return;
                }
            }

            var servicio = new CapaNegocio.Servicios.UsuarioServicio();
            var (ok, msg) = servicio.ActualizarMiPerfil(
                idUsuario,
                txtNombre.Text.Trim(),
                txtApellido.Text.Trim(),
                txtCorreo.Text.Trim(),
                txtTelefono.Text.Trim(),
                txtDireccion.Text.Trim(),
                fotoUrl,
                nuevaPass
            );

            if (ok)
            {
                // Optionally update session Name if changed
                if (Session["Nombre"] != null) 
                {
                    Session["Nombre"] = txtNombre.Text.Trim() + " " + txtApellido.Text.Trim();
                }

                MostrarMensaje("Perfil actualizado exitosamente.", true);
                
                // Clear password fields for security
                txtPassword.Text = "";
                txtConfirmarPass.Text = "";
            }
            else
            {
                MostrarMensaje(msg, false);
            }
        }

        private void MostrarMensaje(string mensaje, bool exito)
        {
            lblMsg.Text = mensaje;
            lblMsg.Visible = true;
            if (exito)
            {
                lblMsg.CssClass = "block w-full text-center px-4 py-3 rounded-xl text-sm font-bold mb-4 bg-green-50 text-green-700 border border-green-100";
            }
            else
            {
                lblMsg.CssClass = "block w-full text-center px-4 py-3 rounded-xl text-sm font-bold mb-4 bg-red-50 text-red-600 border border-red-100";
            }
        }
    }
}