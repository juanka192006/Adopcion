using System;
using CapaNegocio.Servicios;
using CapaDatos;

namespace Proyecto_Integrador.Pages.Adopcion
{
    public partial class ProcAdop3 : System.Web.UI.Page
    {
        private readonly UsuarioServicio _usuarioServicio = new UsuarioServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarDatosUsuario();
            }
        }

        private void CargarDatosUsuario()
        {
            int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
            var user = _usuarioServicio.ObtenerPorId(idUsuario);

            if (user == null) return;

            txtNombre.Text = user.nombre;
            txtApellido.Text = user.apellido;
            txtCedula.Text = user.cedula;
            txtCorreo.Text = user.correo;
            txtTelefono.Text = user.telefono;
            txtDireccion.Text = user.direccion;
            txtCiudad.Text = user.ciudad;
        }

        protected void btnRegresar_Click(object sender, EventArgs e)
        {
            int idMascota;
            if (!int.TryParse(Request.QueryString["id"], out idMascota))
            {
                // fallback si no viene el id
                Response.Redirect("ProcAdop2.aspx");
                return;
            }

            Response.Redirect($"ProcAdop2.aspx?id={idMascota}");
        }

        protected void btnContinuar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int idMascota;
            if (!int.TryParse(Request.QueryString["id"], out idMascota))
            {
                // fallback o error
                return;
            }

            // Guardar datos en el objeto detalle (para persistirlos hasta el final)
            var detalle = new solicitud_adopcion_detalle
            {
                tipo_vivienda = ddlTipoVivienda.SelectedValue,
                vivienda = ddlVivienda.SelectedValue,
                tamano_espacio = txtTamanoEspacio.Text,
                tiene_patio = ddlTienePatio.SelectedValue == "Si",
                areas_seguras = ddlAreasSeguras.SelectedValue == "Si",
                donde_vivira = txtLugarMascota.Text,
                numero_personas = int.TryParse(txtNumeroPersonas.Text, out int n) ? n : (int?)null,
                hay_ninos = ddlHayNinos.SelectedValue == "Si",
                otras_mascotas = ddlOtrasMascotas.SelectedValue == "Si",
                alergias = ddlAlergias.SelectedValue == "Si"
            };

            Session["DetalleSolicitud"] = detalle;

            Response.Redirect($"ProcAdop4.aspx?id={idMascota}");
        }

        protected void btnStep1_Click(object sender, EventArgs e)
        {
            int idMascota;
            if (int.TryParse(Request.QueryString["id"], out idMascota))
            {
                Response.Redirect($"ProcAdop2.aspx?id={idMascota}");
            }
        }

        protected void btnStep2_Click(object sender, EventArgs e)
        {
            // Ya estamos en el paso 2
        }

        protected void btnStep3_Click(object sender, EventArgs e)
        {
            int idMascota;
            if (int.TryParse(Request.QueryString["id"], out idMascota))
            {
                Response.Redirect($"ProcAdop4.aspx?id={idMascota}");
            }
        }
    }
}
