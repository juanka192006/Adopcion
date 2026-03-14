using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_Integrador.Pages.Representates
{
    public partial class Rep_inicio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Validación básica de sesión y rol
                if (Session["Rol"] == null || Session["Rol"].ToString().ToUpper() != "REPRESENTANTESREFUGIOS")
                {
                    Response.Redirect("~/Pages/Account/Login.aspx");
                    return;
                }

                int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                CargarEstadisticas(idUsuario);
            }
        }

        private void CargarEstadisticas(int idUsuario)
        {
            var servicio = new CapaNegocio.Servicios.RefugioServicio();
            var stats = servicio.ObtenerEstadisticas(idUsuario);

            if (stats != null)
            {
                litRefugioNombre.Text = stats.NombreRefugio;
                lblTotalMascotas.Text = stats.TotalMascotas.ToString();
                lblAdopciones.Text = stats.AdopcionesUltimoMes.ToString();
                lblPendientes.Text = stats.SolicitudesPendientes.ToString();
                
                lblPorcentajeOcupado.Text = stats.CapacidadOcupadaPorcentaje.ToString();
                
                // Configurar ancho de la barra
                barCapacidad.Attributes["style"] = $"width: {stats.CapacidadOcupadaPorcentaje}%";
                
                // Cambiar color si rebasa el 80% (Alerta de capacidad)
                if (stats.CapacidadOcupadaPorcentaje >= 80)
                {
                    barCapacidad.Attributes["class"] = "bg-red-500 h-2.5 rounded-full";
                }
            }
            else
            {
                // Manejo si el Representante aún no tiene refugio asignado o error
                litRefugioNombre.Text = "Refugio no asignado";
            }
        }
    }
}