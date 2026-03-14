using System;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Mascotas
{
    public partial class VacunasMascota : System.Web.UI.Page
    {
        private readonly VacunaServicio _servicio = new VacunaServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Rol"] == null || Session["Rol"].ToString() != "ADMIN")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (int.TryParse(Request.QueryString["id"], out int idMascota))
                {
                    hfIdMascota.Value = idMascota.ToString();
                    CargarVacunas();
                    CargarVacunasRegistradas(idMascota);
                }
            }
        }

        private void CargarVacunas()
        {
            ddlVacunas.DataSource = _servicio.ListarVacunas();
            ddlVacunas.DataTextField = "nombre";
            ddlVacunas.DataValueField = "id_vacuna";
            ddlVacunas.DataBind();
        }

        private void CargarVacunasRegistradas(int idMascota)
        {
            gvVacunas.DataSource = _servicio.ListarVacunasDeMascota(idMascota);
            gvVacunas.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            int idMascota = int.Parse(hfIdMascota.Value);
            int idVacuna = int.Parse(ddlVacunas.SelectedValue);

            if (!DateTime.TryParse(txtFecha.Text, out DateTime fecha))
            {
                lblMensaje.Text = "Seleccione una fecha válida.";
                return;
            }

            var (ok, msg) = _servicio.AgregarVacuna(idMascota, idVacuna, fecha);
            lblMensaje.Text = msg;

            if (ok)
                CargarVacunasRegistradas(idMascota);
        }
    }
}
