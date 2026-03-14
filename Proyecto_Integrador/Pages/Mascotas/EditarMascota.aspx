<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditarMascota.aspx.cs"
  Inherits="Proyecto_Integrador.Pages.Mascotas.EditarMascota" %>
  <!DOCTYPE html>
  <html xmlns="http://www.w3.org/1999/xhtml">

  <head runat="server">
    <title>Editar Mascota</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
  </head>

  <body>
    <form id="form1" runat="server" enctype="multipart/form-data">

      <div class="min-h-screen bg-[#f4f7f5] flex items-center justify-center p-8 py-12">
        <div class="w-full max-w-3xl bg-white rounded-xl p-8 shadow-lg border border-gray-100">
          <div class="flex items-center justify-between mb-8 pb-4 border-b border-gray-100">
            <h1 class="text-3xl font-bold text-[#1a4228]">Editar Mascota</h1>
            <a href="MascotasFeed.aspx" class="border-2 border-[#1a4228] text-[#1a4228] rounded-full font-bold px-4 py-1.5 hover:bg-[#d3f0dd] transition-colors text-sm text-center cursor-pointer">Volver</a>
          </div>

          <asp:Label ID="lblMsg" runat="server" CssClass="block text-sm text-red-600 mb-4"></asp:Label>

          <asp:HiddenField ID="hfIdMascota" runat="server" />

          <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <div>
              <asp:TextBox ID="txtNombre" runat="server" placeholder="Nombre"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <asp:TextBox ID="txtEspecie" runat="server" placeholder="Especie *"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <asp:TextBox ID="txtRaza" runat="server" placeholder="Raza"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <asp:DropDownList ID="ddlSexo" runat="server" placeholder="Sexo"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm">
                <asp:ListItem Text="Sexo" Value="" />
                <asp:ListItem Text="MACHO" Value="MACHO" />
                <asp:ListItem Text="HEMBRA" Value="HEMBRA" />
              </asp:DropDownList>
            </div>

            <div>
              <asp:TextBox ID="txtEdad" runat="server" placeholder="Edad aproximada"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <asp:DropDownList ID="ddlTamano" runat="server" placeholder="Tamaño"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm">
                <asp:ListItem Text="Tamaño" Value="" />
                <asp:ListItem Text="PEQUEÑO" Value="PEQUEÑO" />
                <asp:ListItem Text="MEDIANO" Value="MEDIANO" />
                <asp:ListItem Text="GRANDE" Value="GRANDE" />
              </asp:DropDownList>
            </div>

            <div>
              <asp:TextBox ID="txtColor" runat="server" placeholder="Color"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <asp:DropDownList ID="ddlEstadoAdopcion" runat="server" placeholder="Estado adopción"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm">
                <asp:ListItem Text="DISPONIBLE" Value="DISPONIBLE" />
                <asp:ListItem Text="ADOPTADO" Value="ADOPTADA" />
                <asp:ListItem Text="EN TRATAMIENTO" Value="EN_TRATAMIENTO" />

              </asp:DropDownList>
            </div>

            <div class="md:col-span-2">
              <asp:TextBox ID="txtSalud" runat="server" placeholder="Estado de salud"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div class="md:col-span-2">
              <asp:TextBox ID="txtDescripcion" runat="server" TextMode="MultiLine" Rows="4" placeholder="Descripción"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <label class="block text-sm mb-1 text-[#1a4228] font-semibold px-2">Fecha rescate</label>
              <asp:TextBox ID="txtFechaRescate" runat="server"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm"
                placeholder="YYYY-MM-DD" />
            </div>

            <div>
              <label class="block text-sm mb-1 text-transparent px-2 hidden md:block">.</label>
              <asp:TextBox ID="txtIdRefugio" runat="server" placeholder="ID Refugio (opcional)"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div class="md:col-span-2 mt-4">
              <h2 class="text-xl font-bold mb-4 text-[#1a4228]">Comportamiento y temperamento</h2>

              <div class="grid grid-cols-1 md:grid-cols-2 gap-y-3 gap-x-10">
                <asp:Repeater ID="rpTemperamentos" runat="server">
                  <ItemTemplate>
                    <label class="flex items-start gap-2 cursor-pointer select-none">
                      <input type="checkbox" name="tempTags" value="<%# Eval(" tag") %>"
                      class="w-5 h-5 rounded border-gray-300 text-[#75a882] focus:ring-[#75a882]" />
                      <span class="text-sm text-[#1a4228] mt-0.5">
                        <%# Eval("tag") %>
                      </span>
                    </label>
                  </ItemTemplate>
                </asp:Repeater>
              </div>
            </div>

            <div class="md:col-span-2">
              <asp:DropDownList ID="ddlEsterilizado" runat="server" placeholder="¿Esterilizado?"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm">
                <asp:ListItem Text="¿Esterilizado?" Value="" />
                <asp:ListItem Text="Sí" Value="1" />
                <asp:ListItem Text="No" Value="0" />
              </asp:DropDownList>
            </div>



            <!-- Fotos actuales -->
            <div class="md:col-span-2 bg-[#d3f0dd] border border-[#75a882] rounded-xl p-5">
              <h3 class="font-bold text-[#1a4228] mb-3">Fotos actuales (URLs)</h3>
              <asp:Repeater ID="rpFotos" runat="server">
                <ItemTemplate>
                  <div class="text-xs text-[#1a4228] break-all mb-1 font-medium">
                    <%# Container.DataItem %>
                  </div>
                </ItemTemplate>
              </asp:Repeater>
              <p class="text-xs text-[#75a882] font-semibold mt-3">Si vas a reemplazar, marca el checkbox y sube nuevas
                fotos.</p>
            </div>

            <!-- Reemplazar fotos -->
            <div class="md:col-span-2 mt-2">
              <div class="flex items-center gap-2 mb-4 px-2">
                <asp:CheckBox ID="chkReemplazarFotos" runat="server"
                  CssClass="w-5 h-5 rounded border-gray-300 text-[#75a882] focus:ring-[#75a882]" />
                <label class="text-sm font-bold text-[#1a4228]">Reemplazar fotos (máximo 4)</label>
              </div>

              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div class="space-y-2">
                  <label class="cursor-pointer block">
                    <div class="flex items-center gap-2 bg-[#75a882] text-white px-4 py-2 rounded-full text-xs font-semibold hover:bg-[#1a4228] transition-colors w-fit">
                      <i class="fa-solid fa-file-image"></i>
                      <span>Imagen 1...</span>
                    </div>
                    <asp:FileUpload ID="fu1" runat="server" CssClass="hidden" style="display: none;" onchange="updateMascotaFileName(this, 'lblFu1')" />
                  </label>
                  <p id="lblFu1" class="text-[10px] text-[#75a882] font-medium italic pl-1">Sin archivo</p>
                </div>

                <div class="space-y-2">
                  <label class="cursor-pointer block">
                    <div class="flex items-center gap-2 bg-[#75a882] text-white px-4 py-2 rounded-full text-xs font-semibold hover:bg-[#1a4228] transition-colors w-fit">
                      <i class="fa-solid fa-file-image"></i>
                      <span>Imagen 2...</span>
                    </div>
                    <asp:FileUpload ID="fu2" runat="server" CssClass="hidden" style="display: none;" onchange="updateMascotaFileName(this, 'lblFu2')" />
                  </label>
                  <p id="lblFu2" class="text-[10px] text-[#75a882] font-medium italic pl-1">Sin archivo</p>
                </div>

                <div class="space-y-2">
                  <label class="cursor-pointer block">
                    <div class="flex items-center gap-2 bg-[#75a882] text-white px-4 py-2 rounded-full text-xs font-semibold hover:bg-[#1a4228] transition-colors w-fit">
                      <i class="fa-solid fa-file-image"></i>
                      <span>Imagen 3...</span>
                    </div>
                    <asp:FileUpload ID="fu3" runat="server" CssClass="hidden" style="display: none;" onchange="updateMascotaFileName(this, 'lblFu3')" />
                  </label>
                  <p id="lblFu3" class="text-[10px] text-[#75a882] font-medium italic pl-1">Sin archivo</p>
                </div>

                <div class="space-y-2">
                  <label class="cursor-pointer block">
                    <div class="flex items-center gap-2 bg-[#75a882] text-white px-4 py-2 rounded-full text-xs font-semibold hover:bg-[#1a4228] transition-colors w-fit">
                      <i class="fa-solid fa-file-image"></i>
                      <span>Imagen 4...</span>
                    </div>
                    <asp:FileUpload ID="fu4" runat="server" CssClass="hidden" style="display: none;" onchange="updateMascotaFileName(this, 'lblFu4')" />
                  </label>
                  <p id="lblFu4" class="text-[10px] text-[#75a882] font-medium italic pl-1">Sin archivo</p>
                </div>
              </div>
            </div>
          </div>

          <div class="mt-8 flex justify-center">
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar cambios"
              CssClass="px-14 py-3 rounded-full bg-[#ef8a2f] hover:bg-[#d97c2a] transition-colors text-white font-bold text-lg text-center cursor-pointer shadow-[0_4px_10px_rgba(239,138,47,0.4)]"
              OnClick="btnGuardar_Click" />
          </div>

        </div>
      </div>

    </form>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <script>
      function updateMascotaFileName(input, targetId) {
        const label = document.getElementById(targetId);
        if (input.files && input.files.length > 0) {
          label.textContent = input.files[0].name;
          label.classList.add('text-[#1a4228]');
        } else {
          label.textContent = "Sin archivo";
          label.classList.remove('text-[#1a4228]');
        }
      }
    </script>
  </body>

  </html>