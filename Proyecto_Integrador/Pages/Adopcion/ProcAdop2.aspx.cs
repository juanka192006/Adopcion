using System;
using System.Linq;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.Adopcion
{
    public partial class ProcAdop2 : System.Web.UI.Page
    {
        private readonly MascotaServicio _servicio = new MascotaServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IdUsuario"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int idMascota;
                if (!int.TryParse(Request.QueryString["id"], out idMascota))
                {
                    Response.Redirect("~/Pages/User/UserFeed.aspx");
                    return;
                }

                CargarMascota(idMascota);
            }
        }
protected void btnCancelar_Click(object sender, EventArgs e)
{
    int idMascota;
    if (!int.TryParse(Request.QueryString["id"], out idMascota))
    {
        Response.Redirect("ProcAdop1.aspx");
        return;
    }

    Response.Redirect($"ProcAdop1.aspx?id={idMascota}");
}

        private void CargarMascota(int idMascota)
        {
            var m = _servicio.ObtenerPorId(idMascota);

            if (m == null)
            {
                Response.Redirect("~/Pages/User/UserFeed.aspx");
                return;
            }

            lblNombreMascota.Text = m.nombre;

            var foto = _servicio.ObtenerFotos(idMascota)
                                .Select(f => ResolveUrl(f.url_foto))
                                .FirstOrDefault();

            if (!string.IsNullOrWhiteSpace(foto))
                imgMascota.ImageUrl = foto;
        }

        protected void btnContinuar_Click(object sender, EventArgs e)
        {
            if (!chkAceptar.Checked)
            {
                return; // Puedes mostrar mensaje si quieres
            }

            int idMascota;
            if (!int.TryParse(Request.QueryString["id"], out idMascota))
            {
                Response.Redirect("~/Pages/User/UserFeed.aspx");
                return;
            }

            Response.Redirect($"ProcAdop3.aspx?id={idMascota}");
        }

        protected void btnStep1_Click(object sender, EventArgs e)
        {
            // Ya estamos en el paso 1
        }

        protected void btnStep2_Click(object sender, EventArgs e)
        {
            int idMascota;
            if (int.TryParse(Request.QueryString["id"], out idMascota))
            {
                Response.Redirect($"ProcAdop3.aspx?id={idMascota}");
            }
        }

        protected void btnStep3_Click(object sender, EventArgs e)
        {
            int idMascota;
            if (int.TryParse(Request.QueryString["id"], out idMascota))
            {
                // Todavía no existe ProcAdop4.aspx o el paso 3, pero dejamos el link
                Response.Redirect($"ProcAdop4.aspx?id={idMascota}");
            }
        }

        private string ResolveUrlSafe(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return "";

            url = url.Trim();

            if (url.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("https://", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("data:", StringComparison.OrdinalIgnoreCase))
                return url;

            if (url.StartsWith("~"))
                return ResolveUrl(url);

            return ResolveUrl("~/" + url.TrimStart('/'));
        }
    }
}
