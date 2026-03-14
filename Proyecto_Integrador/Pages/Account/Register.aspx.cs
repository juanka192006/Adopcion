using CapaNegocio.DTOs;
using CapaNegocio.Servicios;
using System;
using System.Web.UI.HtmlControls;

namespace Proyecto_Integrador.Pages.Account
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";

            if (!chkTerminos.Checked)
            {
                lblMsg.Text = "Debes aceptar términos y condiciones.";
                return;
            }

            if (txtPass.Text != txtPass2.Text)
            {
                lblMsg.Text = "Las contraseñas no coinciden.";
                return;
            }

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
                    }
                    else
                    {
                        lblMsg.Text = "Formato de imagen no válido. Usa JPG o PNG.";
                        lblMsg.Visible = true;
                        return;
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error al subir la imagen: " + ex.Message;
                    lblMsg.Visible = true;
                    return;
                }
            }

            var dto = new UsuarioRegistroDTO
            {
                Nombre = txtNombre.Text?.Trim(),
                Apellido = txtApellido.Text?.Trim(),
                Correo = txtCorreo.Text?.Trim(),
                Cedula = txtCedula.Text?.Trim(),
                Password = txtPass.Text,
                Telefono = txtTelefono.Text?.Trim(),
                Direccion = null, // si luego lo agregas en UI
                Rol = "ADOPTANTE",
                FotoUrl = fotoUrl
            };

            var servicio = new UsuarioServicio();
            var (ok, msg) = servicio.Registrar(dto);

            if (!ok)
            {
                lblMsg.Text = msg;
                return;
            }

            // Si quieres: redirigir a login
            Response.Redirect("Login.aspx");
        }
    }
}
