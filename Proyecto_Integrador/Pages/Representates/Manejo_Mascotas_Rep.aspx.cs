using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Security;
using System.Web.Script.Serialization;
using CapaNegocio.Servicios;
using System.Collections;
using System.Reflection;

namespace Proyecto_Integrador.Pages.Representates
{
    public partial class Manejo_Mascotas_Rep : System.Web.UI.Page
    {
        private readonly MascotaServicio _servicio = new MascotaServicio();
        private readonly UsuarioServicio _usrServicio = new UsuarioServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IdUsuario"] == null || Session["Rol"]?.ToString() != "REPRESENTANTESREFUGIOS")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                CargarFeed();
            }
        }

        protected void Filtros_Changed(object sender, EventArgs e)
        {
            CargarFeed();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            if (txtBusqueda != null) txtBusqueda.Text = "";
            if (ddlEspecie != null) ddlEspecie.SelectedIndex = 0;
            if (ddlEdad != null) ddlEdad.SelectedIndex = 0;
            if (ddlCiudad != null) ddlCiudad.SelectedIndex = 0;
            CargarFeed();
        }

        private void CargarFeed()
        {
            string busqueda = txtBusqueda?.Text ?? "";
            string especie = ddlEspecie?.SelectedValue ?? "";
            string edad = ddlEdad?.SelectedValue ?? "";
            string ciudad = ddlCiudad?.SelectedValue ?? "";

            int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
            var currentUsr = _usrServicio.ObtenerPorId(idUsuario);
            int? miRefugio = currentUsr?.id_refugio;

            var data = _servicio.ListarMascotasParaFeed(busqueda, especie, edad, ciudad, miRefugio);
            rpMascotas.DataSource = data;
            rpMascotas.DataBind();

            if (data == null || data.Count == 0)
                lblMsg.Text = "No tienes mascotas registradas aún.";
            else
                lblMsg.Text = "";
        }

        protected void rpMascotas_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int idMascota;
            if (!int.TryParse(e.CommandArgument?.ToString(), out idMascota))
                return;

            if (e.CommandName == "EXAMINAR")
            {
                // To be modified to wherever the rep inspects details, maybe a ProcAdop edit equivalent.
                // Assuming "Manejo_Mascotas_Rep" details for now, or just redirect back for a moment.
                // Will leave a JS alert or a redirection
                Response.Redirect($"~/Pages/Representates/Mascota_Rep_Detalle.aspx?id={idMascota}"); // Adjust URL based on existing pages. 
            }
        }

        // Helper methods from UserFeed
        protected string GetFirstPhoto(object fotosObj)
        {
            var fotos = ToFotoList(fotosObj);
            if (fotos.Count > 0) return NormalizeUrl(fotos[0]);

            return "data:image/svg+xml;utf8," +
                   Uri.EscapeDataString("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100' preserveAspectRatio='none'><rect width='100' height='100' fill='white'/><line x1='0' y1='0' x2='100' y2='100' stroke='black' stroke-width='1'/><line x1='100' y1='0' x2='0' y2='100' stroke='black' stroke-width='1'/></svg>");
        }

        protected string PhotosJson(object fotosObj)
        {
            var fotos = ToFotoList(fotosObj).Select(NormalizeUrl).ToList();
            return new JavaScriptSerializer().Serialize(fotos);
        }

        private List<string> ToFotoList(object fotosObj)
        {
            var res = new List<string>();
            if (fotosObj == null) return res;

            if (fotosObj is string s)
            {
                if (!string.IsNullOrWhiteSpace(s)) res.Add(s.Trim());
                return res.Take(4).ToList();
            }

            if (fotosObj is IEnumerable<string> listStr)
                return listStr.Where(x => !string.IsNullOrWhiteSpace(x)).Select(x => x.Trim()).Take(4).ToList();

            if (fotosObj is IEnumerable en)
            {
                foreach (var item in en)
                {
                    if (item == null) continue;

                    if (item is string ss)
                    {
                        if (!string.IsNullOrWhiteSpace(ss)) res.Add(ss.Trim());
                        continue;
                    }

                    var t = item.GetType();
                    var p =
                        t.GetProperty("url_foto", BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase) ??
                        t.GetProperty("UrlFoto", BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase) ??
                        t.GetProperty("url", BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase) ??
                        t.GetProperty("Url", BindingFlags.Public | BindingFlags.Instance | BindingFlags.IgnoreCase);

                    if (p != null)
                    {
                        var v = p.GetValue(item, null)?.ToString();
                        if (!string.IsNullOrWhiteSpace(v)) res.Add(v.Trim());
                    }

                    if (res.Count >= 4) break;
                }
            }

            return res.Take(4).ToList();
        }

        private string NormalizeUrl(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return url;

            url = url.Trim();

            if (url.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("https://", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("data:", StringComparison.OrdinalIgnoreCase))
                return url;

            return ResolveUrl(url.StartsWith("~") ? url : "~/" + url.TrimStart('/'));
        }
    }
}