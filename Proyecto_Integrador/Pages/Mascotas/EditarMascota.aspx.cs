using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using CapaDatos;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Mascotas
{
    public partial class EditarMascota : System.Web.UI.Page
    {
        private readonly MascotaServicio _servicio = new MascotaServicio();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                var idStr = Request.QueryString["id"];
                if (string.IsNullOrWhiteSpace(idStr) || !int.TryParse(idStr, out int id))
                {
                    Response.Redirect("MascotasFeed.aspx");
                    return;
                }

                CargarMascota(id);
                CargarFotos(id);
                CargarTemperamentos(id);

            }
        }

        private void CargarMascota(int idMascota)
        {
            var m = _servicio.ObtenerPorId(idMascota);
            if (m == null)
            {
                lblMsg.Text = "Mascota no encontrada.";
                return;
            }

            hfIdMascota.Value = m.id_mascota.ToString();

            txtNombre.Text = m.nombre;
            txtEspecie.Text = m.especie;
            txtRaza.Text = m.raza;
            txtEdad.Text = m.edad_aproximada.HasValue ? m.edad_aproximada.Value.ToString() : "";
            txtColor.Text = m.color;
            txtSalud.Text = m.estado_salud;
            txtDescripcion.Text = m.descripcion;
            txtFechaRescate.Text = m.fecha_rescate.HasValue ? m.fecha_rescate.Value.ToString("yyyy-MM-dd") : "";
            txtIdRefugio.Text = m.id_refugio.HasValue ? m.id_refugio.Value.ToString() : "";
            ddlEsterilizado.SelectedValue = m.esterilizado ? "1" : "0";


            // Dropdowns
            if (!string.IsNullOrWhiteSpace(m.sexo) && ddlSexo.Items.FindByValue(m.sexo) != null)
                ddlSexo.SelectedValue = m.sexo;

            if (!string.IsNullOrWhiteSpace(m.tamano) && ddlTamano.Items.FindByValue(m.tamano) != null)
                ddlTamano.SelectedValue = m.tamano;

            if (!string.IsNullOrWhiteSpace(m.estado_adopcion) && ddlEstadoAdopcion.Items.FindByValue(m.estado_adopcion) != null)
                ddlEstadoAdopcion.SelectedValue = m.estado_adopcion;
        }

        private void CargarFotos(int idMascota)
        {
            var fotos = _servicio.ObtenerFotos(idMascota)
                                 .Select(f => f.url_foto)
                                 .ToList();

            rpFotos.DataSource = fotos;
            rpFotos.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            var temperamentosSeleccionados = Request.Form.GetValues("tempTags")?.ToList()
                               ?? new List<string>();

            lblMsg.Text = "";

            if (!int.TryParse(hfIdMascota.Value, out int idMascota))
            {
                lblMsg.Text = "ID inválido.";
                return;
            }

            if (string.IsNullOrWhiteSpace(txtEspecie.Text))
            {
                lblMsg.Text = "Especie es obligatoria.";
                return;
            }

            try
            {
                var cambios = new mascotas
                {
                    id_mascota = idMascota,
                    nombre = txtNombre.Text.Trim(),
                    especie = txtEspecie.Text.Trim(),
                    raza = txtRaza.Text.Trim(),
                    sexo = string.IsNullOrWhiteSpace(ddlSexo.SelectedValue) ? null : ddlSexo.SelectedValue,
                    tamano = string.IsNullOrWhiteSpace(ddlTamano.SelectedValue) ? null : ddlTamano.SelectedValue,
                    color = txtColor.Text.Trim(),
                    estado_salud = txtSalud.Text.Trim(),
                    estado_adopcion = ddlEstadoAdopcion.SelectedValue,
                    descripcion = txtDescripcion.Text.Trim()
                };

                if (int.TryParse(txtEdad.Text.Trim(), out int edad))
                    cambios.edad_aproximada = edad;

                if (DateTime.TryParse(txtFechaRescate.Text.Trim(), out DateTime fr))
                    cambios.fecha_rescate = fr.Date;
                else
                    cambios.fecha_rescate = null;

                if (int.TryParse(txtIdRefugio.Text.Trim(), out int idRef))
                    cambios.id_refugio = idRef;
                else
                    cambios.id_refugio = null;
                if (cambios.id_refugio.HasValue)
                {
                    int? idRep = _servicio.ObtenerIdRepresentantePorRefugio(cambios.id_refugio.Value);
                    if (idRep == null)
                    {
                        lblMsg.Text = $"El refugio con ID {cambios.id_refugio.Value} no tiene Representante asignado.";
                        return;
                    }
                    cambios.id_rescatador = idRep.Value;
                }
                else
                {
                    cambios.id_rescatador = null; // si no hay refugio asignado
                }


                bool reemplazar = chkReemplazarFotos.Checked;
                List<string> nuevasUrls = null;

                if (reemplazar)
                {
                    nuevasUrls = new List<string>();
                    GuardarSiExiste(fu1, nuevasUrls);
                    GuardarSiExiste(fu2, nuevasUrls);
                    GuardarSiExiste(fu3, nuevasUrls);
                    GuardarSiExiste(fu4, nuevasUrls);

                    if (nuevasUrls.Count > 4)
                    {
                        lblMsg.Text = "Máximo 4 imágenes.";
                        return;
                    }
                }

                var (ok, msg) = _servicio.ActualizarMascota(cambios, nuevasUrls, reemplazar, temperamentosSeleccionados);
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
        private void CargarTemperamentos(int idMascota)
        {
            var todos = new[]
            {
        "Sociable con otros perros",
        "Requiere paciencia",
        "Sociable con gatos",
        "Tranquilo en casa",
        "No apto para niños pequeños",
        "Juguetón"
    };

            var seleccionados = _servicio.ObtenerTemperamentosPorMascota(idMascota);

            var data = todos.Select(t => new
            {
                tag = t,
                checkedAttr = seleccionados.Contains(t)
            });

            rpTemperamentos.DataSource = data;
            rpTemperamentos.DataBind();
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
