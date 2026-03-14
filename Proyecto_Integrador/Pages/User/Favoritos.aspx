<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Pages/User/UserMaster.master"
    CodeBehind="Favoritos.aspx.cs"
    Inherits="Proyecto_Integrador.Pages.User.Favoritos" %>

<asp:Content ID="HeaderTitleContent" ContentPlaceHolderID="HeaderTitle" runat="server">
    Favoritos
</asp:Content>

<asp:Content ID="MainContentPage" ContentPlaceHolderID="MainContent" runat="server">

    <div class="flex gap-6">

        <div class="flex-1">
            <h1 class="text-xl font-bold mb-4">Mis favoritos</h1>

            <asp:Label ID="lblMsg" runat="server" CssClass="block text-sm text-gray-700 mb-2"></asp:Label>

            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                <asp:Repeater ID="rpFavs" runat="server" OnItemCommand="rpFavs_ItemCommand">
                    <ItemTemplate>
                        <div class="bg-white/70 rounded-lg shadow-sm border border-black/20 overflow-hidden">

                            <!-- Carrusel (igual que feed) -->
                            <div class="relative bg-white border-b border-black/10">
                                <div class="w-full aspect-square overflow-hidden flex items-center justify-center">
                                    <img id='imgfav-<%# Eval("id_mascota") %>'
                                        class="w-full h-full object-cover"
                                        src='<%# GetFirstPhoto(Eval("Fotos")) %>'
                                        alt="foto" />
                                </div>

                                <button type="button"
                                    class="absolute left-3 top-1/2 -translate-y-1/2 bg-white/80 border border-black/30 rounded-full w-10 h-10 flex items-center justify-center"
                                    onclick='prevSlideFav(<%# Eval("id_mascota") %>)'>
                                    ‹
                                </button>

                                <button type="button"
                                    class="absolute right-3 top-1/2 -translate-y-1/2 bg-white/80 border border-black/30 rounded-full w-10 h-10 flex items-center justify-center"
                                    onclick='nextSlideFav(<%# Eval("id_mascota") %>)'>
                                    ›
                                </button>
                            </div>

                            <div class="p-4">
                                <div class="font-semibold text-black text-lg"><%# Eval("nombre") %></div>

                                <div class="text-sm text-gray-700 flex flex-wrap gap-x-4 gap-y-1 mt-2">
                                    <span>🐾 <%# Eval("raza") %></span>
                                    <span>⚥ <%# Eval("sexo") %></span>
                                    <span>📏 <%# Eval("tamano") %></span>
                                </div>

                                <!-- Botones: Corazón (quitar) + Adoptar -->
                                <div class="flex justify-end items-center gap-2 mt-4">

                                    <!-- SOLO este corazón (clickeable) -->
                                    <asp:LinkButton
                                        ID="btnQuitarFav"
                                        runat="server"
                                        CommandName="REMOVE_FAV"
                                        CommandArgument='<%# Eval("id_mascota") %>'
                                        CssClass="w-9 h-9 rounded border border-black/30 bg-white flex items-center justify-center text-lg text-red-600">
            ♥
                                    </asp:LinkButton>

                                    <a class="px-4 py-2 rounded bg-black text-white text-sm hover:bg-black/90"
                                        href='<%# ResolveUrl("~/Pages/Adopcion/ProcAdop1.aspx?id=" + Eval("id_mascota")) %>'>Adoptar
                                    </a>

                                </div>

                                <!-- Guardamos fotos JSON para carrusel -->
                                <script type="text/javascript">
                                    window.__petsFav = window.__petsFav || {};
                                    window.__petsFav['<%# Eval("id_mascota") %>'] = <%# PhotosJson(Eval("Fotos")) %>;
                                </script>

                            </div>
                        </div>
                    </ItemTemplate>

                </asp:Repeater>
            </div>
        </div>

        <aside class="w-64 bg-white/50 rounded-lg p-4">
            <h3 class="font-semibold text-black mb-4">Búsquedas recientes</h3>
        </aside>

    </div>
    <script type="text/javascript">
        window.__idxFav = window.__idxFav || {};

        function setImageFav(petId) {
            var arr = (window.__petsFav && window.__petsFav[petId]) ? window.__petsFav[petId] : [];
            if (!arr || arr.length === 0) return;
            var i = window.__idxFav[petId] || 0;
            var img = document.getElementById('imgfav-' + petId);
            if (img) img.src = arr[i];
        }

        function nextSlideFav(petId) {
            var arr = (window.__petsFav && window.__petsFav[petId]) ? window.__petsFav[petId] : [];
            if (!arr || arr.length === 0) return;
            var i = window.__idxFav[petId] || 0;
            i = (i + 1) % arr.length;
            window.__idxFav[petId] = i;
            setImageFav(petId);
        }

        function prevSlideFav(petId) {
            var arr = (window.__petsFav && window.__petsFav[petId]) ? window.__petsFav[petId] : [];
            if (!arr || arr.length === 0) return;
            var i = window.__idxFav[petId] || 0;
            i = (i - 1 + arr.length) % arr.length;
            window.__idxFav[petId] = i;
            setImageFav(petId);
        }
        function initFavCarousels() {
            if (!window.__petsFav) return;

            for (var petId in window.__petsFav) {
                if (!window.__petsFav.hasOwnProperty(petId)) continue;
                window.__idxFav[petId] = window.__idxFav[petId] || 0;
                setImageFav(petId);
            }
        }

        document.addEventListener("DOMContentLoaded", initFavCarousels);
        window.addEventListener("load", initFavCarousels);

    </script>


</asp:Content>
