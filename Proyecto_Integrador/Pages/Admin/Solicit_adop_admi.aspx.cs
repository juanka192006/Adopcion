using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using CapaNegocio.Servicios;
using CapaNegocio.DTOs;
using CapaDatos;

namespace Proyecto_Integrador.Pages.Admin
{
    public partial class Solicit_adop_admi : System.Web.UI.Page
    {
        private readonly SolicitudServicio _servicio = new SolicitudServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Rol"] == null || Session["Rol"].ToString().ToUpper() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarSolicitudes();
            }
        }

        private void CargarSolicitudes()
        {
            var lista = _servicio.ListarTodasSolicitudes();
            gvSolicitudes.DataSource = lista;
            gvSolicitudes.DataBind();
        }

        protected void gvSolicitudes_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "VerDetalle")
            {
                int idSolicitud = Convert.ToInt32(e.CommandArgument);
                ViewState["IdSolicitudSeleccionada"] = idSolicitud;
                MostrarDetalles(idSolicitud);
            }
        }

        private void MostrarDetalles(int idSolicitud)
        {
            SolicitudDetalleDTO data = _servicio.ObtenerDetalleCompleto(idSolicitud);
            if (data == null) return;

            solicitudes_adopcion solicitud = data.Solicitud;
            usuarios usuario = data.Usuario;
            mascotas mascota = data.Mascota;
            solicitud_adopcion_detalle detalle = data.Detalle;
            List<solicitud_documentos> docs = data.Documentos;

            // Llenar literales
            litNombreAdoptante.Text = $"{usuario.nombre} {usuario.apellido}";
            litCedula.Text = "C.I: " + usuario.cedula;
            litContacto.Text = "📞 " + (usuario.telefono ?? "N/A") + " | ✉ " + usuario.correo;
            litDireccion.Text = "📍 " + (usuario.direccion ?? "N/A");

            litNombreMascota.Text = mascota.nombre;

            if (detalle != null)
            {
                litTipoViv.Text = detalle.tipo_vivienda;
                litTamano.Text = detalle.tamano_espacio;
                litPatio.Text = detalle.tiene_patio == true ? "Sí" : "No";
                litSeguro.Text = detalle.areas_seguras == true ? "Sí" : "No";
            }

            // Documentos
            rptDocs.DataSource = docs;
            rptDocs.DataBind();

            pnlDetalle.Visible = true;
        }

        protected void btnClose_Click(object sender, EventArgs e)
        {
            pnlDetalle.Visible = false;
        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            Procesar(true);
        }

        protected void btnRechazar_Click(object sender, EventArgs e)
        {
            Procesar(false);
        }

        private void Procesar(bool aceptada)
        {
            if (ViewState["IdSolicitudSeleccionada"] == null) return;

            int id = (int)ViewState["IdSolicitudSeleccionada"];
            var (ok, msg) = _servicio.ProcesarSolicitud(id, aceptada);

            if (ok)
            {
                pnlDetalle.Visible = false;
                CargarSolicitudes();
                // Opcional: Mostrar mensaje de éxito
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{msg}');", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('Error: {msg}');", true);
            }
        }
    }
}
