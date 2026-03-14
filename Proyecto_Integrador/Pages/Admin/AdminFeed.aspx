<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Pages/Admin/AdminMaster.Master"
  CodeBehind="AdminFeed.aspx.cs" Inherits="Proyecto_Integrador.Pages.Admin.AdminFeed" %>

  <asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Header -->
    <header class="h-20 bg-white border-b border-gray-200 flex items-center justify-between px-8 shadow-sm">
      <div class="text-2xl font-bold text-[#1a4228]">Gestión de Usuarios</div>

      <asp:Button ID="btnCrearNuevo" runat="server" Text="Crear nuevo usuario"
        CssClass="bg-[#ef8a2f] text-white rounded-full font-bold px-6 py-2 hover:opacity-80 transition-opacity shadow-sm cursor-pointer"
        OnClick="btnCrearNuevo_Click" />
    </header>

    <!-- Contenido -->
    <main class="p-8">
      <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-100">
        <div class="flex items-center justify-between mb-6">
          <h2 class="text-lg font-bold text-[#1a4228]">Listado de Usuarios Registrados</h2>
          <asp:Label ID="lblMsg" runat="server" CssClass="text-sm font-semibold text-red-600 bg-red-50 px-3 py-1 rounded-md hidden"></asp:Label>
        </div>

        <div class="overflow-x-auto">
          <asp:GridView ID="gvUsuarios" runat="server" AutoGenerateColumns="False" CssClass="w-full text-left border-collapse"
            GridLines="None" OnRowCommand="gvUsuarios_RowCommand">

            <HeaderStyle CssClass="bg-[#75a882] text-white" />
            <RowStyle CssClass="border-b border-gray-100 hover:bg-gray-50 transition-colors" />

            <Columns>
              <asp:BoundField DataField="id_usuario" HeaderText="ID" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tl-lg" />
              <asp:BoundField DataField="cedula" HeaderText="Cédula" ItemStyle-CssClass="p-4 font-medium text-gray-700" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="nombre" HeaderText="Nombre" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="apellido" HeaderText="Apellido" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="correo" HeaderText="Correo" ItemStyle-CssClass="p-4 text-gray-600" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="rol" HeaderText="Rol" ItemStyle-CssClass="p-4 font-bold text-[#75a882]" HeaderStyle-CssClass="p-4" />
              <asp:BoundField DataField="estado" HeaderText="Estado" ItemStyle-CssClass="p-4 text-gray-500" HeaderStyle-CssClass="p-4" />

              <asp:TemplateField HeaderText="Acciones" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tr-lg">
                <ItemTemplate>
                  <div class="flex items-center gap-2">
                    <asp:LinkButton runat="server" CommandName="EDITAR" CommandArgument='<%# Eval("id_usuario") %>'
                      CssClass="border-2 border-[#1a4228] text-[#1a4228] rounded-full font-bold px-4 py-1.5 hover:bg-[#d3f0dd] transition-colors text-xs text-center cursor-pointer">
                      Editar
                    </asp:LinkButton>

                    <asp:LinkButton runat="server" CommandName="ELIMINAR" CommandArgument='<%# Eval("id_usuario") %>'
                      OnClientClick="return confirm('¿Seguro que deseas desactivar este usuario?');"
                      CssClass="border-2 border-red-600 text-red-600 rounded-full font-bold px-4 py-1.5 hover:bg-red-50 transition-colors text-xs text-center cursor-pointer">
                      Eliminar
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