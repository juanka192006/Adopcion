<%@ Page Language="C#" MasterPageFile="~/Pages/User/UserMaster.Master" AutoEventWireup="true"
    CodeBehind="ProcAdop1.aspx.cs" Inherits="Proyecto_Integrador.Pages.Adopcion.ProcAdop1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script type="text/javascript">
        function toggleSection(id, iconId) {
            var el = document.getElementById(id);
            var ic = document.getElementById(iconId);

            if (!el) return;

            var isHidden = el.classList.contains("hidden");
            if (isHidden) {
                el.classList.remove("hidden");
                if (ic) ic.classList.add("rotate-180");
            } else {
                el.classList.add("hidden");
                if (ic) ic.classList.remove("rotate-180");
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    <span class="text-[1.15rem] md:text-[1.3rem] font-extrabold tracking-tight" style="color:#193b29;">
        Ficha informativa
    </span>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-5xl mx-auto bg-white p-8 rounded shadow">

        <!-- =================== PARTE SUPERIOR =================== -->
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">

            <!-- Carrusel grande -->
            <div class="relative bg-white border rounded overflow-hidden">
                <div class="w-full aspect-square lg:aspect-[4/3] overflow-hidden flex items-center justify-center">
                    <asp:Image ID="imgPrincipal" runat="server" ClientIDMode="Static"
                        CssClass="w-full h-full object-cover" />
                </div>

                <!-- Flecha izquierda -->
                <button type="button"
                    class="absolute left-3 top-1/2 -translate-y-1/2 bg-white/80 border border-black/30 rounded-full w-11 h-11 flex items-center justify-center text-2xl"
                    onclick="prevSlide()">
                    ‹
                </button>

                <!-- Flecha derecha -->
                <button type="button"
                    class="absolute right-3 top-1/2 -translate-y-1/2 bg-white/80 border border-black/30 rounded-full w-11 h-11 flex items-center justify-center text-2xl"
                    onclick="nextSlide()">
                    ›
                </button>

                <!-- Puntos -->
                <div class="absolute bottom-3 left-0 right-0 flex items-center justify-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-black/60"></span>
                    <span class="w-2 h-2 rounded-full bg-black/20"></span>
                    <span class="w-2 h-2 rounded-full bg-black/20"></span>
                    <span class="w-2 h-2 rounded-full bg-black/20"></span>
                </div>
            </div>

            <!-- Información -->
            <div class="flex-1">
                <div class="flex items-center justify-between">
                    <h1 class="text-2xl font-bold">
                        <asp:Label ID="lblNombreMascota" runat="server" />
                    </h1>

                    <span class="text-sm px-3 py-1 rounded bg-green-200 text-green-900">
                        <asp:Label ID="lblEstado" runat="server" />
                    </span>
                </div>

                <p class="mt-4 text-gray-700">
                    <asp:Label ID="lblDescripcion" runat="server" />
                </p>
            </div>

        </div>

        <!-- LITERAL para inyectar el JSON de fotos -->
        <asp:Literal ID="litFotosJson" runat="server"></asp:Literal>

        <!-- JS Carrusel (una sola mascota) -->
        <script type="text/javascript">
            window.__petPhotos = window.__petPhotos || [];
            window.__idx = window.__idx || 0;

            function setImage() {
                var arr = window.__petPhotos || [];
                if (!arr || arr.length === 0) return;

                var img = document.getElementById('imgPrincipal');
                if (!img) return;

                img.src = arr[window.__idx] || arr[0];
            }

            function nextSlide() {
                var arr = window.__petPhotos || [];
                if (!arr || arr.length === 0) return;

                window.__idx = (window.__idx + 1) % arr.length;
                setImage();
            }

            function prevSlide() {
                var arr = window.__petPhotos || [];
                if (!arr || arr.length === 0) return;

                window.__idx = (window.__idx - 1 + arr.length) % arr.length;
                setImage();
            }
        </script>

        <!-- =================== DATOS DE LA MASCOTA (DESPLEGABLE) =================== -->
        <div class="mt-10">
            <button type="button" class="w-full flex items-center justify-between text-xl font-semibold text-center"
                onclick="toggleSection('secDatosMascota','icDatosMascota')">
                <span class="mx-auto">Datos de la mascota</span>
                <span id="icDatosMascota" class="ml-2 transition-transform duration-200">▾</span>
            </button>

            <div id="secDatosMascota" class="hidden mt-6">
                <div class="grid grid-cols-2 gap-4 text-sm">
                    <div><b>Tipo:</b>
                        <asp:Label ID="lblEspecie" runat="server" />
                    </div>
                    <div><b>Tamaño:</b>
                        <asp:Label ID="lblTamano" runat="server" />
                    </div>

                    <div><b>Raza:</b>
                        <asp:Label ID="lblRaza" runat="server" />
                    </div>
                    <div><b>Sexo:</b>
                        <asp:Label ID="lblSexo" runat="server" />
                    </div>

                    <div><b>Edad:</b>
                        <asp:Label ID="lblEdad" runat="server" />
                        años
                    </div>
                    <div><b>Estado de salud:</b>
                        <asp:Label ID="lblSalud" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- =================== COMPORTAMIENTO (DESPLEGABLE) =================== -->
        <div class="mt-10">
            <button type="button" class="w-full flex items-center justify-between text-xl font-semibold text-center"
                onclick="toggleSection('secTemperamento','icTemperamento')">
                <span class="mx-auto">Comportamiento y temperamento</span>
                <span id="icTemperamento" class="ml-2 transition-transform duration-200">▾</span>
            </button>

            <div id="secTemperamento" class="hidden mt-6">
                <div class="grid grid-cols-2 gap-4 text-sm">
                    <asp:Repeater ID="rpTemperamentos" runat="server">
                        <ItemTemplate>
                            <div>• <%# Container.DataItem %></div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>

        <!-- =================== VACUNAS (DESPLEGABLE) =================== -->
        <div class="mt-10">
            <button type="button" class="w-full flex items-center justify-between text-xl font-semibold text-center"
                onclick="toggleSection('secVacunas','icVacunas')">
                <span class="mx-auto">Vacunas</span>
                <span id="icVacunas" class="ml-2 transition-transform duration-200">▾</span>
            </button>

            <div id="secVacunas" class="hidden mt-6 text-sm">
                <asp:Repeater ID="rpVacunas" runat="server">
                    <ItemTemplate>
                        <div class="flex justify-between border-b py-2">
                            <span><%# Eval("nombre") %></span>
                            <span><%# Eval("fecha_aplicacion", "{0:dd/MM/yyyy}" ) %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <div class="flex gap-2 border-b py-2 mt-2">
                    <span><b>Esterilizado:</b></span>
                    <span class="font-semibold">
                        <asp:Label ID="lblEsterilizado" runat="server" />
                    </span>
                </div>
            </div>
        </div>

        <!-- =================== REQUISITOS FIJOS =================== -->
        <h2 class="text-xl font-semibold mt-10 text-center">Requisitos de adopción recomendados</h2>

        <div class="grid grid-cols-2 gap-4 mt-6 text-sm">
            <div>• Casa con patio</div>
            <div>• Dueño con experiencia previa</div>
            <div>• Hogar responsable y comprometido</div>
            <div>• No se entrega fuera de la ciudad</div>
        </div>

        <!-- =================== BOTONES =================== -->
        <div class="flex justify-center mt-10 gap-4">
            <asp:LinkButton ID="btnVolver" runat="server"
                CssClass="px-10 py-3 rounded-full border-2 border-[#1a4228] text-[#1a4228] font-bold text-center cursor-pointer hover:bg-[#d3f0dd] transition-colors"
                OnClick="btnVolver_Click">
                Volver
            </asp:LinkButton>

            <asp:LinkButton ID="btnContinuar" runat="server"
                CssClass="px-10 py-3 rounded-full font-extrabold text-center cursor-pointer transition-all uppercase tracking-widest"
                Style="color: #e38424; background: rgba(227,132,36,.08); border: 1px solid #e38424;"
                onmouseover="this.style.background='rgba(227,132,36,.14)'; this.style.borderColor='#e38424';"
                onmouseout="this.style.background='rgba(227,132,36,.08)'; this.style.borderColor='#e38424';"
                OnClick="btnContinuar_Click">
    Iniciar solicitud de adopción
            </asp:LinkButton>

        </div>
</asp:Content>