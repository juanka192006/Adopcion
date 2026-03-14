<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditarRefugio.aspx.cs"
  Inherits="Proyecto_Integrador.Pages.Refugios.EditarRefugio" %>

  <!DOCTYPE html>
  <html xmlns="http://www.w3.org/1999/xhtml">

  <head runat="server">
    <title>Editar Refugio</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
  </head>

  <body>
    <form id="form1" runat="server">

      <div class="min-h-screen bg-[#f4f7f5] flex items-center justify-center p-8 py-12">
        <div class="w-full max-w-2xl bg-white rounded-xl p-8 shadow-lg border border-gray-100">
          <div class="flex items-center justify-between mb-8 pb-4 border-b border-gray-100">
            <h1 class="text-3xl font-bold text-[#1a4228]">Editar Refugio</h1>
            <a href="RefugiosFeed.aspx" class="border-2 border-[#1a4228] text-[#1a4228] rounded-full font-bold px-4 py-1.5 hover:bg-[#d3f0dd] transition-colors text-sm text-center cursor-pointer">Volver</a>
          </div>

          <asp:Label ID="lblMsg" runat="server" CssClass="block text-sm text-red-600 mb-4"></asp:Label>
          <asp:HiddenField ID="hfId" runat="server" />

          <div class="space-y-5">
            <div>
              <asp:TextBox ID="txtNombre" runat="server" placeholder="Nombre *"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div>
              <asp:TextBox ID="txtDireccion" runat="server" placeholder="Dirección *"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
              <div>
                <asp:TextBox ID="txtTelefono" runat="server" placeholder="Teléfono"
                  CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
              </div>

              <div>
                <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" placeholder="Correo"
                  CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
              </div>
            </div>

            <div>
              <asp:TextBox ID="txtCapacidad" runat="server" placeholder="Capacidad"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
            </div>

            <div class="mt-8 flex justify-center">
              <asp:Button ID="btnGuardar" runat="server" Text="Guardar cambios"
                CssClass="px-14 py-3 rounded-full bg-[#ef8a2f] hover:bg-[#d97c2a] transition-colors text-white font-bold text-lg text-center cursor-pointer shadow-[0_4px_10px_rgba(239,138,47,0.4)]"
                OnClick="btnGuardar_Click" />
            </div>
          </div>

        </div>
      </div>

    </form>
  </body>

  </html>