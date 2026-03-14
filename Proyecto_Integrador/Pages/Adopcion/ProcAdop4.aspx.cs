using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;
using CapaDatos;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Adopcion
{
    public partial class ProcAdop4 : System.Web.UI.Page
    {
        private readonly SolicitudServicio _solicitudServicio = new SolicitudServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string uploadPath = Server.MapPath("~/Uploads/Documents/");
                if (!System.IO.Directory.Exists(uploadPath))
                {
                    System.IO.Directory.CreateDirectory(uploadPath);
                }
                ActualizarVistaDocumentos();
            }
        }

        private List<KeyValuePair<string, string>> DocumentosCargados
        {
            get
            {
                if (ViewState["DocsList"] == null) ViewState["DocsList"] = new List<KeyValuePair<string, string>>();
                return (List<KeyValuePair<string, string>>)ViewState["DocsList"];
            }
            set { ViewState["DocsList"] = value; }
        }

        protected void UploadDoc_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string tipo = btn.CommandArgument;
            FileUpload fu = null;

            switch (tipo)
            {
                case "CEDULA_FRENTE": fu = fuCedulaF; break;
                case "CEDULA_DORSO": fu = fuCedulaP; break;
                case "PLANILLA_SERVICIO": fu = fuPlanilla; break;
                case "HOGAR": fu = fuHogar; break;
            }

            if (fu != null && fu.HasFile)
            {
                var docs = DocumentosCargados;

                // Validación de límites
                if (tipo == "HOGAR")
                {
                    int countHogar = docs.Count(d => d.Key == "HOGAR");
                    if (countHogar >= 3)
                    {
                        // Limite alcanzado
                        return;
                    }
                }
                else
                {
                    // Para otros (Cédula, Planilla), solo permitimos uno. Reemplazamos si ya existe.
                    docs.RemoveAll(d => d.Key == tipo);
                }

                try
                {
                    string ext = System.IO.Path.GetExtension(fu.FileName).ToLower();
                    string fileName = $"{tipo}_{Guid.NewGuid()}{ext}";
                    string relativePath = "~/Uploads/Documents/" + fileName;
                    string fullPath = Server.MapPath(relativePath);
                    
                    fu.SaveAs(fullPath);

                    docs.Add(new KeyValuePair<string, string>(tipo, relativePath));
                    DocumentosCargados = docs;

                    ActualizarVistaDocumentos();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error subiendo archivo: " + ex.Message);
                }
            }
        }

        private void ActualizarVistaDocumentos()
        {
            var docs = DocumentosCargados;
            
            // Labels de estado
            SetStatusLabel(lblStatusCedulaF, docs.Any(d => d.Key == "CEDULA_FRENTE"), "CEDULA_FRENTE");
            SetStatusLabel(lblStatusCedulaP, docs.Any(d => d.Key == "CEDULA_DORSO"), "CEDULA_DORSO");
            SetStatusLabel(lblStatusPlanilla, docs.Any(d => d.Key == "PLANILLA_SERVICIO"), "PLANILLA_SERVICIO");
            
            // Para Hogar mostramos contador
            int countHogar = docs.Count(d => d.Key == "HOGAR");
            if (countHogar > 0)
            {
                lblStatusHogar.Text = $"✅ {countHogar}/3 Cargados";
                lblStatusHogar.CssClass = "text-xs text-green-500 font-bold";
            }
            else
            {
                lblStatusHogar.Text = "Pendiente (máx 3)";
                lblStatusHogar.CssClass = "text-xs text-gray-400 italic";
            }

            // Lista literal
            if (docs.Count > 0)
            {
                string html = "";
                foreach (var kvp in docs)
                {
                    string nombreLimpio = kvp.Key.Replace("_", " ").ToLower();
                    html += $"<li class='flex items-center gap-2 text-[10px] text-green-700 bg-green-50 p-1.5 rounded border border-green-100'>" +
                           $"<span class='text-green-500 font-bold'>✓</span> {nombreLimpio}</li>";
                }
                litFilesList.Text = html;
            }
            else
            {
                litFilesList.Text = "<li class='text-gray-400 text-xs italic'>Ningún archivo seleccionado</li>";
            }
        }

        private void SetStatusLabel(Label lbl, bool cargado, string tipo)
        {
            if (cargado)
            {
                lbl.Text = "✅ Cargado";
                lbl.CssClass = "text-xs text-green-500 font-bold";
            }
            else
            {
                lbl.Text = "Pendiente";
                lbl.CssClass = "text-xs text-gray-400 italic";
            }
        }

        protected void btnStep1_Click(object sender, EventArgs e)
        {
            Response.Redirect($"ProcAdop2.aspx?id={GetIdMascota()}");
        }

        protected void btnStep2_Click(object sender, EventArgs e)
        {
            Response.Redirect($"ProcAdop3.aspx?id={GetIdMascota()}");
        }

        protected void btnStep3_Click(object sender, EventArgs e)
        {
        }

        protected void btnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect($"ProcAdop3.aspx?id={GetIdMascota()}");
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            try
            {
                int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                int idMascota = GetIdMascota();
                var detalle = Session["DetalleSolicitud"] as solicitud_adopcion_detalle;

                if (detalle == null)
                {
                    Response.Redirect($"ProcAdop3.aspx?id={idMascota}");
                    return;
                }

                if (DocumentosCargados.Count == 0) return;

                _solicitudServicio.CrearSolicitudFinal(idUsuario, idMascota, detalle, DocumentosCargados);

                Session["DetalleSolicitud"] = null;
                Response.Redirect("~/Pages/User/UserFeed.aspx?message=success");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error al enviar solicitud: " + ex.Message);
            }
        }

        private int GetIdMascota()
        {
            if (int.TryParse(Request.QueryString["id"], out int id))
                return id;
            return 0;
        }
    }
}