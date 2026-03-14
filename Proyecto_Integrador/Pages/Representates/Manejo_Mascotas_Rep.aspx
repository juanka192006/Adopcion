<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Pages/Representates/RepresentantesMaster.Master" 
  CodeBehind="Manejo_Mascotas_Rep.aspx.cs" Inherits="Proyecto_Integrador.Pages.Representates.Manejo_Mascotas_Rep" %>

<asp:Content ID="HeadTitleRep" ContentPlaceHolderID="head" runat="server">
    <!-- Extra head elements if needed -->
</asp:Content>

<asp:Content ID="MainContentRep" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

  <div class="space-y-8">

    <!-- Header Section -->
    <div class="flex justify-between items-end">
      <div>
        <h1 class="text-4xl font-extrabold tracking-tight" style="color:#193b29;">Manejo de Mascotas</h1>
        <p class="mt-2 text-sm font-medium" style="color:#6b7280;">Administra y revisa todo el inventario de peludos 🐾</p>
      </div>
    </div>

    <!-- Filter Bar -->
    <div class="p-4 rounded-3xl shadow-sm flex flex-wrap items-center gap-4"
         style="background:#ffffff; border:1px solid rgba(116,171,140,.18);">
      <div class="flex-1 min-w-[250px]">
        <div class="relative flex items-center">
          <span class="absolute left-4" style="color:#c4c4c4;">🔍</span>
          <asp:TextBox ID="txtBusqueda" runat="server" placeholder="Buscar por nombre, raza..."
            CssClass="w-full border-none rounded-2xl py-3 pl-11 pr-4 text-sm font-semibold transition-all"
            Style="background:#f5f5f5; color:#193b29; outline:none;"
            onfocus="this.style.boxShadow='0 0 0 3px rgba(116,171,140,.18)'"
            onblur="this.style.boxShadow='none'"
            AutoPostBack="true" OnTextChanged="Filtros_Changed" />
        </div>
      </div>

      <div class="flex items-center gap-3">
        <asp:DropDownList ID="ddlEspecie" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Filtros_Changed"
                CssClass="border-none rounded-2xl py-3 px-4 text-xs font-extrabold cursor-pointer"
                Style="background:#f5f5f5; color:#193b29;"
                onfocus="this.style.boxShadow='0 0 0 3px rgba(116,171,140,.18)'"
                onblur="this.style.boxShadow='none'">
          <asp:ListItem Text="Especie: Todas" Value="Todas"></asp:ListItem>
          <asp:ListItem Text="Perros" Value="Perro"></asp:ListItem>
          <asp:ListItem Text="Gatos" Value="Gato"></asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlEdad" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Filtros_Changed"
                CssClass="border-none rounded-2xl py-3 px-4 text-xs font-extrabold cursor-pointer"
                Style="background:#f5f5f5; color:#193b29;"
                onfocus="this.style.boxShadow='0 0 0 3px rgba(116,171,140,.18)'"
                onblur="this.style.boxShadow='none'">
          <asp:ListItem Text="Edad: Todas" Value="Todas"></asp:ListItem>
          <asp:ListItem Text="Cachorro" Value="Cachorro"></asp:ListItem>
          <asp:ListItem Text="Adulto" Value="Adulto"></asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlCiudad" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Filtros_Changed"
                CssClass="border-none rounded-2xl py-3 px-4 text-xs font-extrabold cursor-pointer"
                Style="background:#f5f5f5; color:#193b29;"
                onfocus="this.style.boxShadow='0 0 0 3px rgba(116,171,140,.18)'"
                onblur="this.style.boxShadow='none'">
          <asp:ListItem Text="Ciudad: Todas" Value="Todas"></asp:ListItem>
          <asp:ListItem Text="Quito" Value="Quito"></asp:ListItem>
          <asp:ListItem Text="Guayaquil" Value="Guayaquil"></asp:ListItem>
        </asp:DropDownList>

        <!-- Botón Limpiar -->
        <asp:LinkButton ID="btnLimpiar" runat="server" OnClick="btnLimpiar_Click"
            CssClass="px-6 py-3 text-xs font-extrabold rounded-2xl transition-all uppercase tracking-widest inline-flex items-center gap-2"
            Style="color:#e38424; background:rgba(227,132,36,.08); border:1px solid rgba(227,132,36,.18); text-decoration:none;"
            onmouseover="this.style.background='rgba(227,132,36,.14)'"
            onmouseout="this.style.background='rgba(227,132,36,.08)'">
            <i class="fa-solid fa-trash-can text-[10px]"></i> Limpiar
        </asp:LinkButton>
      </div>
    </div>

    <!-- Grid de Mascotas -->
    <asp:Label ID="lblMsg" runat="server" CssClass="block text-sm text-red-600 mb-2"></asp:Label>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
      <asp:Repeater ID="rpMascotas" runat="server" OnItemCommand="rpMascotas_ItemCommand">
        <ItemTemplate>

          <div class="group rounded-[32px] overflow-hidden shadow-sm hover:shadow-xl transition-all duration-300 flex flex-col h-full"
               style="background:#ffffff; border:1px solid rgba(116,171,140,.16);">

            <!-- Imagen -->
            <div class="relative aspect-square overflow-hidden" style="background:#f5f5f5;">
              <img id='img-<%# Eval("id_mascota") %>'
                   class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110"
                   src='<%# GetFirstPhoto(Eval("Fotos")) %>' alt="Mascota" />

              <!-- Carousel Nav -->
              <div class="absolute inset-x-0 top-1/2 -translate-y-1/2 flex justify-between px-3 opacity-0 group-hover:opacity-100 transition-opacity">
                <button type="button"
                        onclick='prevSlide(<%# Eval("id_mascota") %>)'
                        class="w-8 h-8 rounded-full bg-white/90 shadow-md flex items-center justify-center"
                        style="color:#193b29;">‹</button>
                <button type="button"
                        onclick='nextSlide(<%# Eval("id_mascota") %>)'
                        class="w-8 h-8 rounded-full bg-white/90 shadow-md flex items-center justify-center"
                        style="color:#193b29;">›</button>
              </div>
            </div>

            <!-- Info -->
            <div class="p-6 flex flex-col flex-1">
              <div class="mb-4">
                <h3 class="text-xl font-extrabold mb-1" style="color:#193b29;">
                  <%# Eval("nombre") %>
                </h3>
                <p class="text-[10px] font-extrabold uppercase tracking-widest leading-none" style="color:#9ca3af;">
                  <%# Eval("raza") %> • <%# Eval("edad_aproximada") %> años
                </p>
              </div>

              <div class="mt-auto flex items-center justify-center">
                <asp:LinkButton ID="btnExaminar" runat="server"
                  CommandName="EXAMINAR"
                  CommandArgument='<%# Eval("id_mascota") %>'
                  CssClass="px-8 py-2 text-[10px] font-black uppercase rounded-xl shadow-sm transition-all inline-block"
                  Style="background:#cae6d7 !important;
                         color:#193b29 !important;
                         border:1px solid #74ab8c !important;
                         text-decoration:none !important;"
                  onmouseover="this.style.background='#b9dcc7'; this.style.borderColor='#5f9a78';"
                  onmouseout="this.style.background='#cae6d7'; this.style.borderColor='#74ab8c';"
                  onmousedown="this.style.background='#abd1ba'; this.style.borderColor='#4f8667';"
                  onmouseup="this.style.background='#b9dcc7'; this.style.borderColor='#5f9a78';">
                  Examinar
                </asp:LinkButton>
              </div>
            </div>

            <!-- Fotos Data Binding -->
            <script type="text/javascript">
              window.__pets = window.__pets || {};
              window.__pets['<%# Eval("id_mascota") %>'] = <%# PhotosJson(Eval("Fotos")) %>;
            </script>

          </div>

        </ItemTemplate>
      </asp:Repeater>
    </div>

  </div>

  <!-- JS Logic -->
  <script type="text/javascript">
      window.__idx = window.__idx || {};

      function setImage(petId) {
          var arr = (window.__pets && window.__pets[petId]) ? window.__pets[petId] : [];
          if (!arr || arr.length === 0) return;
          var i = window.__idx[petId] || 0;
          var img = document.getElementById('img-' + petId);
          if (img) img.src = arr[i];
      }

      function nextSlide(petId) {
          var arr = (window.__pets && window.__pets[petId]) ? window.__pets[petId] : [];
          if (!arr || arr.length === 0) return;
          var i = window.__idx[petId] || 0;
          i = (i + 1) % arr.length;
          window.__idx[petId] = i;
          setImage(petId);
      }

      function prevSlide(petId) {
          var arr = (window.__pets && window.__pets[petId]) ? window.__pets[petId] : [];
          if (!arr || arr.length === 0) return;
          var i = window.__idx[petId] || 0;
          i = (i - 1 + arr.length) % arr.length;
          window.__idx[petId] = i;
          setImage(petId);
      }
  </script>

</asp:Content>
