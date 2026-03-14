using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using CapaNegocio.Servicios;
using System.Web.Script.Serialization;


namespace Proyecto_Integrador.Pages.Adopcion
{
    public partial class ProcAdop1 : System.Web.UI.Page
    {
        private readonly MascotaServicio _servicio = new MascotaServicio();
        private readonly VacunaServicio _vacunaServicio = new VacunaServicio();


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

        private void CargarMascota(int idMascota)
        {
            var m = _servicio.ObtenerPorId(idMascota);

            if (m == null)
            {
                Response.Redirect("~/Pages/User/UserFeed.aspx");
                return;
            }

            lblNombreMascota.Text = m.nombre;
            lblEstado.Text = m.estado_adopcion;
            lblDescripcion.Text = m.descripcion ?? "Sin descripción.";

            lblEspecie.Text = m.especie;
            lblRaza.Text = m.raza;
            lblSexo.Text = m.sexo;
            lblEdad.Text = m.edad_aproximada?.ToString();
            lblTamano.Text = m.tamano;

            lblEsterilizado.Text = m.esterilizado ? "Sí" : "No";


            var fotos = _servicio.ObtenerFotos(idMascota)
                     .Select(f => ResolveUrlSafe(f.url_foto))
                     .Where(x => !string.IsNullOrWhiteSpace(x))
                     .ToList();

            if (fotos.Any())
            {
                imgPrincipal.ImageUrl = fotos[0];
            }
            else
            {
                imgPrincipal.ImageUrl = ResolveUrl("~/Images/no-image.png");
            }

            var json = new JavaScriptSerializer().Serialize(fotos);
            litFotosJson.Text = "<script type='text/javascript'>window.__petPhotos = " + json + "; window.__idx = 0;</script>";


            var temps = _servicio.ObtenerTemperamentosPorMascota(idMascota);

            rpTemperamentos.DataSource = temps;
            rpTemperamentos.DataBind();


            var vacunas = _vacunaServicio.ListarVacunasDeMascota(idMascota);

            rpVacunas.DataSource = vacunas;
            rpVacunas.DataBind();



        }


        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/User/UserFeed.aspx");
        }

        protected void btnContinuar_Click(object sender, EventArgs e)
        {
            int idMascota;

            if (!int.TryParse(Request.QueryString["id"], out idMascota))
            {
                Response.Redirect("~/Pages/User/UserFeed.aspx");
                return;
            }

            Response.Redirect($"ProcAdop2.aspx?id={idMascota}");
        }


        // ================== HELPERS (sin dynamic) ==================

        private object GetPropValue(object obj, string propName)
        {
            if (obj == null) return null;
            var p = obj.GetType().GetProperty(propName, BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase);
            return p == null ? null : p.GetValue(obj, null);
        }

        private int GetIntProp(object obj, string propName)
        {
            if (obj == null) return 0;

            var p = obj.GetType().GetProperty(propName, BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase);
            if (p == null) return 0;

            var val = p.GetValue(obj, null);
            if (val == null) return 0;

            int n;
            return int.TryParse(val.ToString(), out n) ? n : 0;
        }

        private string GetStringProp(object obj, string propName)
        {
            if (obj == null) return "";

            var p = obj.GetType().GetProperty(propName, BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase);
            if (p == null) return "";

            var val = p.GetValue(obj, null);
            return (val ?? "").ToString();
        }

        private string GetFirstPhotoFromFotosObj(object fotosObj)
        {
            var fotos = ToFotoList(fotosObj);
            if (fotos.Count > 0) return ResolveUrlSafe(fotos[0]);

            // Placeholder igual que en feed
            return "data:image/svg+xml;utf8," +
                   Uri.EscapeDataString("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100' preserveAspectRatio='none'><rect width='100' height='100' fill='white'/><line x1='0' y1='0' x2='100' y2='100' stroke='black' stroke-width='1'/><line x1='100' y1='0' x2='0' y2='100' stroke='black' stroke-width='1'/></svg>");
        }

        private List<string> ToFotoList(object fotosObj)
        {
            if (fotosObj == null) return new List<string>();

            // Si viene como IEnumerable<string>
            if (fotosObj is IEnumerable<string> listStr)
                return listStr.Where(x => !string.IsNullOrWhiteSpace(x)).Take(4).ToList();

            return new List<string>();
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
