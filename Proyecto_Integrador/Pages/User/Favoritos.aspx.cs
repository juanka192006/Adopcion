using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using System.Web.Script.Serialization;
using CapaNegocio.Servicios;

namespace Proyecto_Integrador.Pages.User
{
    public partial class Favoritos : System.Web.UI.Page
    {
        private readonly FavoritoServicio _favServicio = new FavoritoServicio();
        private readonly MascotaServicio _servicio = new MascotaServicio();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                CargarFavoritos();
        }

        private void CargarFavoritos()
        {
            int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
            var favs = _favServicio.ListarIdsFavoritos(idUsuario);

            if (favs.Count == 0)
            {
                lblMsg.Text = "Aún no tienes mascotas en favoritos. Marca con ♥ desde el feed.";
                rpFavs.DataSource = null;
                rpFavs.DataBind();
                return;
            }

            var lista = _servicio.ListarMascotasParaFeed();

            var data = lista
                .Where(x => favs.Contains(GetIntProp(x, "id_mascota")))
                .ToList();

            rpFavs.DataSource = data;
            rpFavs.DataBind();

            lblMsg.Text = data.Count == 0 ? "No se encontraron mascotas favoritas." : "";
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

        protected void rpFavs_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "REMOVE_FAV")
            {
                int idMascota;
                if (!int.TryParse(e.CommandArgument?.ToString(), out idMascota))
                    return;

                int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                _favServicio.QuitarFavorito(idUsuario, idMascota);

                CargarFavoritos(); // recarga y la tarjeta desaparece
            }
        }

        // ✅ Primera foto o placeholder (usando ResolveUrlSafe)
        protected string GetFirstPhoto(object fotosObj)
        {
            var fotos = ToFotoList(fotosObj);
            if (fotos.Count > 0) return ResolveUrlSafe(fotos[0]);

            return "data:image/svg+xml;utf8," +
                   Uri.EscapeDataString("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100' preserveAspectRatio='none'><rect width='100' height='100' fill='white'/><line x1='0' y1='0' x2='100' y2='100' stroke='black' stroke-width='1'/><line x1='100' y1='0' x2='0' y2='100' stroke='black' stroke-width='1'/></svg>");
        }

        protected string PhotosJson(object fotosObj)
        {
            var fotos = ToFotoList(fotosObj).Select(ResolveUrlSafe).ToList();
            var js = new JavaScriptSerializer();
            return js.Serialize(fotos);
        }

        private List<string> ToFotoList(object fotosObj)
        {
            if (fotosObj == null) return new List<string>();

            if (fotosObj is IEnumerable<string> listStr)
                return listStr.Where(x => !string.IsNullOrWhiteSpace(x)).Take(4).ToList();

            return new List<string>();
        }

        private string ResolveUrlSafe(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return url;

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
