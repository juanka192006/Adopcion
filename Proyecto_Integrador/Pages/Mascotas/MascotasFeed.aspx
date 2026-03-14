<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Pages/Admin/AdminMaster.Master"
  CodeBehind="MascotasFeed.aspx.cs" Inherits="Proyecto_Integrador.Pages.Mascotas.MascotasFeed" %>

  <asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <header class="h-20 bg-white border-b border-gray-200 flex items-center justify-between px-8 shadow-sm">
      <div class="text-2xl font-bold text-[#1a4228]">Gestión de Mascotas</div>

      <asp:Button ID="btnCrearMascota" runat="server" Text="Crear mascota"
        CssClass="bg-[#ef8a2f] text-white rounded-full font-bold px-6 py-2 hover:opacity-80 transition-opacity shadow-sm cursor-pointer"
        OnClick="btnCrearMascota_Click" />
    </header>

    <main class="p-8">
      <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-100">
        <div class="flex items-center justify-between mb-6">
          <h2 class="text-lg font-bold text-[#1a4228]">Listado de Mascotas</h2>
          <asp:Label ID="lblMsg" runat="server" CssClass="text-sm font-semibold text-red-600 bg-red-50 px-3 py-1 rounded-md hidden"></asp:Label>
        </div>

        <div class="overflow-x-auto">
          <asp:GridView ID="gvMascotas" runat="server" AutoGenerateColumns="False" CssClass="w-full text-left border-collapse"
            GridLines="None" OnRowCommand="gvMascotas_RowCommand">

            <HeaderStyle CssClass="bg-[#75a882] text-white" />
            <RowStyle CssClass="border-b border-gray-100 hover:bg-gray-50 transition-colors" />

            <Columns>
              <asp:BoundField DataField="id_mascota" HeaderText="ID" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tl-lg" />
              <asp:BoundField DataField="nombre" HeaderText="Nombre" ItemStyle-CssClass="p-4 font-bold text-gray-800" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="especie" HeaderText="Especie" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="raza" HeaderText="Raza" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="sexo" HeaderText="Sexo" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="edad_aproximada" HeaderText="Edad" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="tamano" HeaderText="Tamaño" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="estado_adopcion" HeaderText="Adopción" ItemStyle-CssClass="p-4 font-bold text-[#75a882]" HeaderStyle-CssClass="p-4" />

              <asp:TemplateField HeaderText="Acciones" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tr-lg">
                <ItemTemplate>
                  <div class="flex flex-wrap gap-2">
                    <asp:LinkButton runat="server" CommandName="EDITAR" CommandArgument='<%# Eval("id_mascota") %>'
                      CssClass="border-2 border-[#1a4228] text-[#1a4228] rounded-full font-bold px-3 py-1 text-xs hover:bg-[#d3f0dd] transition-colors cursor-pointer text-center">
                      Editar
                    </asp:LinkButton>

                    <asp:LinkButton runat="server" CommandName="ELIMINAR" CommandArgument='<%# Eval("id_mascota") %>'
                      OnClientClick="return confirm('¿Seguro que deseas eliminar (lógico) esta mascota?');"
                      CssClass="border-2 border-red-600 text-red-600 rounded-full font-bold px-3 py-1 text-xs hover:bg-red-50 transition-colors cursor-pointer text-center">
                      Eliminar
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnVacunas" runat="server" CommandName="VACUNAS"
                      CommandArgument='<%# Eval("id_mascota") %>'
                      CssClass="bg-[rgba(227,132,36,0.1)] border border-[#e38424] text-[#e38424] rounded-full font-bold px-3 py-1 text-xs hover:bg-[rgba(227,132,36,0.2)] transition-colors cursor-pointer text-center">
                      Vacunas
                    </asp:LinkButton>
                  </div>
                </ItemTemplate>
              </asp:TemplateField>
            </Columns>

          </asp:GridView>
        </div>
      </div>
    </main>

  </asp:Content>