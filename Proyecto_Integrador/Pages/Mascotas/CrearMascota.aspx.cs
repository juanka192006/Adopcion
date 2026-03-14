using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using CapaDatos;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Mascotas
{
    public partial class CrearMascota : System.Web.UI.Page
    {
        private readonly MascotaServicio _servicio = new MascotaServicio();
        private void CargarTemperamentos()
        {
            var tags = new[]
            {
        new { tag = "Sociable con otros perros" },
        new { tag = "Requiere paciencia" },
        new { tag = "Sociable con gatos" },
        new { tag = "Tranquilo en casa" },
        new { tag = "No apto para niños pequeños" },
        new { tag = "Juguetón" }
    };

            rpTemperamentos.DataSource = tags;
            rpTemperamentos.DataBind();
        }


        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarRazasPorEspecie(""); // inicial
                CargarTemperamentos();
            }
        }

        protected void ddlEspecie_SelectedIndexChanged(object sender, EventArgs e)
        {
            CargarRazasPorEspecie(ddlEspecie.SelectedValue);
        }

        private void CargarRazasPorEspecie(string especie)
        {
            ddlRaza.Items.Clear();
            ddlRaza.Items.Add(new System.Web.UI.WebControls.ListItem("Indefinido", "Indefinido"));

            if (especie == "Perro")
            {
                string[] razasPerro =
                {
                    "Labrador Retriever","Golden Retriever","Pastor Alemán","Bulldog","Poodle (Caniche)",
                    "Chihuahua","Beagle","Rottweiler","Husky Siberiano","Shih Tzu","Pitbull","Mestizo"
                };
                foreach (var r in razasPerro) ddlRaza.Items.Add(new System.Web.UI.WebControls.ListItem(r, r));
            }
            else if (especie == "Gato")
            {
                string[] razasGato =
                {
                    "Siamés","Persa","Maine Coon","Bengalí","Sphynx","Ragdoll","British Shorthair",
                    "Scottish Fold","Angora","Criollo","Mestizo"
                };
                foreach (var r in razasGato) ddlRaza.Items.Add(new System.Web.UI.WebControls.ListItem(r, r));
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";
            var temperamentosSeleccionados = Request.Form.GetValues("tempTags")?.ToList()
                                           ?? new List<string>();


            // Validaciones obligatorias
            if (string.IsNullOrWhiteSpace(ddlEspecie.SelectedValue))
            {
                lblMsg.Text = "Debe seleccionar la especie (Perro o Gato).";
                return;
            }

            if (string.IsNullOrWhiteSpace(txtFechaRescate.Text))
            {
                lblMsg.Text = "Debe seleccionar la fecha de rescate.";
                return;
            }

            if (!int.TryParse(txtIdRefugio.Text.Trim(), out int idRefugio))
            {
                lblMsg.Text = "ID de refugio inválido.";
                return;
            }



            if (string.IsNullOrWhiteSpace(ddlSalud.SelectedValue))
            {
                lblMsg.Text = "Debe seleccionar el estado de salud.";
                return;
            }
            if (string.IsNullOrWhiteSpace(ddlEsterilizado.SelectedValue))
            {
                lblMsg.Text = "Debe indicar si la mascota está esterilizada.";
                return;
            }


            if (!DateTime.TryParse(txtFechaRescate.Text.Trim(), out DateTime fr))
            {
                lblMsg.Text = "Fecha de rescate inválida.";
                return;
            }

            // Guardar imágenes (0..4)
            var urls = new List<string>();
            GuardarSiExiste(fu1, urls);
            GuardarSiExiste(fu2, urls);
            GuardarSiExiste(fu3, urls);
            GuardarSiExiste(fu4, urls);

            if (urls.Count > 4)
            {
                lblMsg.Text = "Máximo 4 imágenes.";
                return;
            }

            try
            {
                // Antes de insertar: validar que existan FK (refugio y rescatador)
                // Si no existen, te damos un mensaje bonito (sin excepción SQL)
                if (!_servicio.ExisteRefugio(idRefugio))
                {
                    lblMsg.Text = $"El refugio con ID {idRefugio} no existe. Primero registra un refugio.";
                    return;
                }
                // Obtener representante del refugio (como solo puede existir 1, se deduce)
                int? idRepresentante = _servicio.ObtenerIdRepresentantePorRefugio(idRefugio);
                if (idRepresentante == null)
                {
                    lblMsg.Text = $"El refugio con ID {idRefugio} no tiene un Representante asignado. Primero asigna uno.";
                    return;
                }


                var nueva = new mascotas
                {
                    nombre = txtNombre.Text.Trim(),
                    especie = ddlEspecie.SelectedValue,             // "Perro" o "Gato"
                    raza = ddlRaza.SelectedValue,                   // raza dependiente
                    sexo = string.IsNullOrWhiteSpace(ddlSexo.SelectedValue) ? null : ddlSexo.SelectedValue,
                    tamano = string.IsNullOrWhiteSpace(ddlTamano.SelectedValue) ? null : ddlTamano.SelectedValue,
                    color = txtColor.Text.Trim(),
                    estado_salud = ddlSalud.SelectedValue,          // MALO/DELICADO/...
                    estado_adopcion = ddlEstadoAdopcion.SelectedValue,
                    descripcion = txtDescripcion.Text.Trim(),
                    fecha_rescate = fr.Date,
                    id_refugio = idRefugio,
                    id_rescatador = idRepresentante.Value,
                    esterilizado = ddlEsterilizado.SelectedValue == "1"

                };

                if (int.TryParse(txtEdad.Text.Trim(), out int edad)) nueva.edad_aproximada = edad;

                var (ok, msg, _) = _servicio.CrearMascota(nueva, urls, temperamentosSeleccionados);

                if (!ok)
                {
                    lblMsg.Text = msg;
                    return;
                }

                Response.Redirect("MascotasFeed.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }

        private void GuardarSiExiste(System.Web.UI.WebControls.FileUpload fu, List<string> urls)
        {
            if (fu == null || !fu.HasFile) return;

            string ext = Path.GetExtension(fu.FileName).ToLower();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp")
                return;

            string folderRel = "~/Uploads/Mascotas/";
            string folderAbs = Server.MapPath(folderRel);
            if (!Directory.Exists(folderAbs)) Directory.CreateDirectory(folderAbs);

            string nombre = Guid.NewGuid().ToString("N") + ext;
            string pathAbs = Path.Combine(folderAbs, nombre);
            fu.SaveAs(pathAbs);

            urls.Add(folderRel + nombre);
        }
    }
}
