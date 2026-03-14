using System;
using System.Collections.Generic;
using System.Linq;
using CapaNegocio.Servicios;
using CapaNegocio.DTOs;

namespace Proyecto_Integrador.Pages.User
{
    public partial class Mis_Solicitudes : System.Web.UI.Page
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
                CargarSolicitudes();
            }
        }

        private void CargarSolicitudes()
        {
            int idUsuario = (int)Session["IdUsuario"];
            var solicitudes = _solicitudServicio.ListarSolicitudesPorUsuario(idUsuario);

            if (solicitudes != null && solicitudes.Count > 0)
            {
                rptSolicitudes.DataSource = solicitudes;
                rptSolicitudes.DataBind();
                pnlSinSolicitudes.Visible = false;
            }
            else
            {
                rptSolicitudes.Visible = false;
                pnlSinSolicitudes.Visible = true;
            }
        }
    }
}