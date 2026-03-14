using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Security;
using System.Web.Script.Serialization;
using CapaNegocio.Servicios;
using System.Collections.Generic;
using System.Web;
using System.Web.Services;
using System.Collections;
using System.Reflection;



namespace Proyecto_Integrador.Pages.User
{


    public partial class UserFeed : System.Web.UI.Page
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
                int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                _favIds = _favServicio.ListarIdsFavoritos(idUsuario); // cache en request
                CargarFeed();
            }
            else
            {
                // En postbacks, también necesitamos los ids para pintar corazones si se re-bindea
                int idUsuario = Convert.ToInt32(Session["IdUsuario"]);
                _favIds = _favServicio.ListarIdsFavoritos(idUsuario);
            }


        }
        // ===== Favoritos en Session =====
        private HashSet<int> FavoritosSesion
        {
            get
            {
                if (Session["Favoritos"] == null)
                    Session["Favoritos"] = new HashSet<int>();
                return (HashSet<int>)Session["Favoritos"];
            }
        }

        protected bool IsFavorito(object idMascotaObj)
        {
            if (idMascotaObj == null) return false;
            int idMascota;
            if (!int.TryParse(idMascotaObj.ToString(), out idMascota)) return false;

            return _favIds != null && _favIds.Contains(idMascota);
        }


        // ===== Evento general de botones dentro del Repeater =====
        protected void rpMascotas_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int idMascota;
            if (!int.TryParse(e.CommandArgument?.ToString(), out idMascota))
                return;

            if (e.CommandName == "TOGGLE_FAV")
            {
                if (FavoritosSesion.Contains(idMascota))
                    FavoritosSesion.Remove(idMascota);
                else
                    FavoritosSesion.Add(idMascota);

                CargarFeed(); // para refrescar el color del corazón
                return;
            }

            if (e.CommandName == "ADOPTAR")
            {
                Response.Redirect("~/Pages/Adopcion/ProcAdop1.aspx?id=" + idMascota);
                return;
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

            var data = _servicio.ListarMascotasParaFeed(busqueda, especie, edad, ciudad);
            rpMascotas.DataSource = data;
            rpMascotas.DataBind();

            if (data == null || data.Count == 0)
                lblMsg.Text = "No hay mascotas registradas aún.";
            else
                lblMsg.Text = "";
        }

        // Primer foto o placeholder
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


        protected string ShortDesc(object descObj)
        {
            var s = (descObj ?? "").ToString().Trim();
            if (string.IsNullOrEmpty(s)) return "Sin descripción por el momento.";
            if (s.Length <= 220) return s;
            return s.Substring(0, 220) + "...";
        }
        protected string EstadoBonito(object estadoObj, object sexoObj)
        {
            var estado = (estadoObj ?? "").ToString().Trim().ToUpper();
            var sexo = (sexoObj ?? "").ToString().Trim().ToUpper(); // MACHO / HEMBRA

            // Si viene de BD como ADOPTADA y es macho => ADOPTADO
            if (estado == "ADOPTADA" && sexo == "MACHO")
                return "ADOPTADO";

            return estado; // DISPONIBLE, EN_TRATAMIENTO, etc.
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

            // Si ya viene como http/https o data: lo dejamos
            if (url.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("https://", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("data:", StringComparison.OrdinalIgnoreCase))
                return url;

            // Si es ruta relativa, la resolvemos
            return ResolveUrl(url.StartsWith("~") ? url : "~/" + url.TrimStart('/'));
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Response.Redirect("~/Pages/Account/Login.aspx");
        }
        private readonly FavoritoServicio _favServicio = new FavoritoServicio();
        private HashSet<int> _favIds;


        [WebMethod(EnableSession = true)]
        public static bool ToggleFavorito(int idMascota)
        {
            var ctx = HttpContext.Current;
            if (ctx?.Session?["IdUsuario"] == null) return false;

            int idUsuario = Convert.ToInt32(ctx.Session["IdUsuario"]);

            var fav = new FavoritoServicio();
            return fav.ToggleFavorito(idUsuario, idMascota);
        }

    }

}
