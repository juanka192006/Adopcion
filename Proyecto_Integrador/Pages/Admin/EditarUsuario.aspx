<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditarUsuario.aspx.cs" Inherits="Proyecto_Integrador.Pages.Admin.EditarUsuario" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Editar Usuario</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body>
<form id="form1" runat="server">

    <div class="min-h-screen bg-[#f4f7f5] flex items-center justify-center p-8 py-12">
        <div class="w-full max-w-2xl bg-white rounded-xl shadow-lg border border-gray-100 p-8">

            <div class="flex items-center justify-between mb-8 pb-4 border-b border-gray-100">
                <h1 class="text-3xl font-bold text-[#1a4228]">Editar Usuario</h1>
            </div>

            <asp:Label ID="lblMsg" runat="server" CssClass="block text-sm font-semibold text-red-600 bg-red-50 px-4 py-2 rounded-md mb-6 hidden"></asp:Label>

            <asp:HiddenField ID="hfIdUsuario" runat="server" />

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-2">Cédula</label>
                    <asp:TextBox ID="txtCedula" runat="server" CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] focus:border-transparent outline-none transition-all" MaxLength="10" />
                </div>

                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-2">Rol</label>
                    <asp:DropDownList ID="ddlRol" runat="server" CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] focus:border-transparent outline-none transition-all appearance-none cursor-pointer">
                        <asp:ListItem Text="ADMIN" Value="ADMIN" />
                        <asp:ListItem Text="ADOPTANTE" Value="ADOPTANTE" />
                        <asp:ListItem Text="RESCATADOR" Value="RESCATADOR" />
                    </asp:DropDownList>
                </div>

                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-2">Nombre</label>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] focus:border-transparent outline-none transition-all" />
                </div>

                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-2">Apellido</label>
                    <asp:TextBox ID="txtApellido" runat="server" CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] focus:border-transparent outline-none transition-all" />
                </div>

                <div class="md:col-span-2">
                    <label class="block text-sm font-bold text-gray-700 mb-2">Correo Electrónico</label>
                    <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] focus:border-transparent outline-none transition-all" />
                </div>

                <div class="md:col-span-2">
                    <label class="block text-sm font-bold text-gray-700 mb-2">Teléfono</label>
                    <asp:TextBox ID="txtTelefono" runat="server" CssClass="w-full px-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 focus:ring-2 focus:ring-[#75a882] focus:border-transparent outline-none transition-all" />
                </div>
            </div>

            <div class="mt-10 flex gap-4 pt-6 border-t border-gray-100">
                <a href="AdminFeed.aspx" class="px-8 py-3 bg-white border-2 border-[#1a4228] text-[#1a4228] rounded-full font-bold text-center hover:bg-[#d3f0dd] transition-colors cursor-pointer w-1/2">
                    Cancelar
                </a>
                
                <asp:Button ID="btnGuardar" runat="server" Text="Guardar cambios"
                    CssClass="px-8 py-3 bg-[#ef8a2f] text-white rounded-full font-bold text-center hover:opacity-80 transition-opacity cursor-pointer w-1/2"
                    OnClick="btnGuardar_Click" />
            </div>

        </div>
    </div>

</form>
</body>
</html>
