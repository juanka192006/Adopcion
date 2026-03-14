using System;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var servicio = new DashboardServicio();
                var m = servicio.ObtenerMetricasAdmin();

                lblUsuarios.Text = m.Usuarios.ToString();
                lblRepresentantes.Text = m.Representantes.ToString();
                lblAdministradores.Text = m.Administradores.ToString();

                lblMascotas.Text = m.Mascotas.ToString();
                lblAprobadas.Text = m.Aprobadas.ToString();
                lblRechazadas.Text = m.Rechazadas.ToString();

                lblRefugios.Text = m.Refugios.ToString();
            }
        }
    }
}
