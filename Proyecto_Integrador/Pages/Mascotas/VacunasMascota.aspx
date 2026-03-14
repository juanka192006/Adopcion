<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Pages/Admin/AdminMaster.Master"
    CodeBehind="VacunasMascota.aspx.cs"
    Inherits="Proyecto_Integrador.Pages.Mascotas.VacunasMascota" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <header class="h-20 bg-white border-b border-gray-200 flex items-center justify-between px-8 shadow-sm">
      <div class="text-2xl font-bold text-[#1a4228]">Historial de Vacunas</div>
      <asp:Button ID="btnVolver" runat="server" Text="Volver a Mascotas"
          CssClass="border-2 border-[#1a4228] text-[#1a4228] rounded-full font-bold px-6 py-2 hover:bg-[#d3f0dd] transition-colors text-sm text-center cursor-pointer"
          PostBackUrl="~/Pages/Mascotas/MascotasFeed.aspx" />
    </header>

    <main class="p-8">
        <asp:Label ID="lblMensaje" runat="server" CssClass="block text-sm font-semibold text-red-600 bg-red-50 px-4 py-2 rounded-md mb-6 hidden"></asp:Label>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
            <!-- Formulario Nueva Vacuna -->
            <div class="lg:col-span-1 bg-white p-6 rounded-xl shadow-sm border border-gray-100">
                <h3 class="text-lg font-bold text-[#1a4228] mb-6 border-b pb-2">Registrar Vacuna</h3>
                <asp:HiddenField ID="hfIdMascota" runat="server" />

                <div class="mb-4">
                    <label class="block text-sm font-bold text-gray-700 mb-2">Vacuna</label>
                    <asp:DropDownList ID="ddlVacunas" runat="server"
                        CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] outline-none" />
                </div>

                <div class="mb-6">
                    <label class="block text-sm font-bold text-gray-700 mb-2">Fecha Aplicación</label>
                    <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"
                        CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] outline-none" />
                </div>

                <asp:Button ID="btnGuardar" runat="server" Text="Registrar"
                    CssClass="w-full px-6 py-3 bg-[#ef8a2f] text-white rounded-full font-bold hover:opacity-80 transition-opacity cursor-pointer shadow-sm"
                    OnClick="btnGuardar_Click" />
            </div>

            <!-- Tabla de Vacunas -->
            <div class="lg:col-span-2 bg-white p-6 rounded-xl shadow-sm border border-gray-100">
                <h3 class="text-lg font-bold text-[#1a4228] mb-6 border-b pb-2">Vacunas Registradas</h3>

                <div class="overflow-x-auto">
                    <asp:GridView ID="gvVacunas" runat="server" AutoGenerateColumns="False" CssClass="w-full text-left border-collapse"
                        GridLines="None">
                        <HeaderStyle CssClass="bg-[#75a882] text-white" />
                        <RowStyle CssClass="border-b border-gray-100 hover:bg-gray-50 transition-colors" />

                        <Columns>
                            <asp:BoundField DataField="nombre" HeaderText="Vacuna" ItemStyle-CssClass="p-4 font-medium text-gray-700" HeaderStyle-CssClass="p-4 rounded-tl-lg" />
                            <asp:BoundField DataField="fecha_aplicacion" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tr-lg" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </main>
</asp:Content>
