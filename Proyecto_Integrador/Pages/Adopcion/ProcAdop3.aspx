<%@ Page Language="C#" MasterPageFile="~/Pages/User/UserMaster.Master" AutoEventWireup="true"
    CodeBehind="ProcAdop3.aspx.cs" Inherits="Proyecto_Integrador.Pages.Adopcion.ProcAdop3" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
        Datos del Adoptante
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <div class="max-w-4xl mx-auto bg-white p-10 rounded shadow">

            <!-- STEPPER (solo 1 y 2 en naranja) -->
            <div class="flex items-center justify-center gap-6 mb-8">

                <!-- Paso 1 (naranja) -->
                <asp:LinkButton ID="btnStep1" runat="server" OnClick="btnStep1_Click"
                    CssClass="w-10 h-10 rounded-full bg-[#ef8a2f] text-white flex items-center justify-center font-bold hover:opacity-80 transition-opacity">
                    1
                </asp:LinkButton>

                <!-- Línea 1-2 (naranja) -->
                <div class="w-24 h-1 bg-[#ef8a2f]"></div>

                <!-- Paso 2 (naranja) -->
                <asp:LinkButton ID="btnStep2" runat="server" OnClick="btnStep2_Click"
                    CssClass="w-10 h-10 rounded-full bg-[#ef8a2f] text-white flex items-center justify-center font-bold hover:opacity-80 transition-opacity">
                    2
                </asp:LinkButton>

                <!-- Línea 2-3 (gris) -->
                <div class="w-24 h-1 bg-gray-300"></div>

                <!-- Paso 3 (gris) -->
                <asp:LinkButton ID="btnStep3" runat="server" OnClick="btnStep3_Click"
                    CssClass="w-10 h-10 rounded-full bg-gray-300 text-black flex items-center justify-center font-bold hover:opacity-80 transition-opacity">
                    3
                </asp:LinkButton>

            </div>

            <h1 class="text-2xl font-bold text-center mb-2">Datos del adoptante</h1>
            <p class="text-center text-gray-600 mb-8">
                Verifica que tu información esté completa y actualizada
            </p>

            <!-- ================= SECCIÓN 1 ================= -->
            <h2 class="font-semibold mb-4">1. Datos personales básicos (OBLIGATORIOS)</h2>

            <div class="grid grid-cols-2 gap-4 text-sm mb-8">
                <div>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="border p-2 w-full" placeholder="Nombre" />
                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <asp:TextBox ID="txtApellido" runat="server" CssClass="border p-2 w-full" placeholder="Apellido" />
                    <asp:RequiredFieldValidator ID="rfvApellido" runat="server" ControlToValidate="txtApellido"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <asp:TextBox ID="txtCedula" runat="server" CssClass="border p-2 w-full" placeholder="Cédula" />
                    <asp:RequiredFieldValidator ID="rfvCedula" runat="server" ControlToValidate="txtCedula"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="border p-2 w-full" placeholder="Correo" />
                    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                    <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                        ErrorMessage="Correo inválido" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <asp:TextBox ID="txtTelefono" runat="server" CssClass="border p-2 w-full" placeholder="Teléfono" />
                    <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <asp:TextBox ID="txtCiudad" runat="server" CssClass="border p-2 w-full" placeholder="Ciudad" />
                    <asp:RequiredFieldValidator ID="rfvCiudad" runat="server" ControlToValidate="txtCiudad"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div class="col-span-2">
                    <asp:TextBox ID="txtDireccion" runat="server" CssClass="border p-2 w-full"
                        placeholder="Dirección" />
                    <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
            </div>

            <!-- ================= SECCIÓN 2 ================= -->
            <h2 class="font-semibold mb-4">2. Información del hogar</h2>

            <div class="grid grid-cols-2 gap-4 text-sm mb-8">
                <div>
                    <label class="block text-gray-700 mb-1">Tipo de vivienda</label>
                    <asp:DropDownList ID="ddlTipoVivienda" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Casa" Value="Casa" />
                        <asp:ListItem Text="Departamento" Value="Departamento" />
                        <asp:ListItem Text="Suite" Value="Suite" />
                        <asp:ListItem Text="Otro" Value="Otro" />
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="block text-gray-700 mb-1">Estado de vivienda</label>
                    <asp:DropDownList ID="ddlVivienda" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Propia" Value="Propia" />
                        <asp:ListItem Text="Rentada" Value="Rentada" />
                        <asp:ListItem Text="Prestada / Familia" Value="Prestada" />
                    </asp:DropDownList>
                </div>
                <div>
                    <asp:TextBox ID="txtTamanoEspacio" runat="server" CssClass="border p-2 w-full"
                        placeholder="Tamaño aprox. del espacio" />
                    <asp:RequiredFieldValidator ID="rfvTamano" runat="server" ControlToValidate="txtTamanoEspacio"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <label class="block text-gray-700 mb-1">¿Tiene patio?</label>
                    <asp:DropDownList ID="ddlTienePatio" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Sí" Value="Si" />
                        <asp:ListItem Text="No" Value="No" />
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="block text-gray-700 mb-1">¿Áreas seguras?</label>
                    <asp:DropDownList ID="ddlAreasSeguras" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Sí" Value="Si" />
                        <asp:ListItem Text="No" Value="No" />
                    </asp:DropDownList>
                </div>
                <div>
                    <asp:TextBox ID="txtLugarMascota" runat="server" CssClass="border p-2 w-full"
                        placeholder="Donde vivirá la mascota" />
                    <asp:RequiredFieldValidator ID="rfvLugar" runat="server" ControlToValidate="txtLugarMascota"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
            </div>

            <!-- ================= SECCIÓN 3 ================= -->
            <h2 class="font-semibold mb-4">3. Composición del hogar</h2>

            <div class="grid grid-cols-2 gap-4 text-sm mb-8">
                <div>
                    <label class="block text-gray-700 mb-1">N° personas</label>
                    <asp:TextBox ID="txtNumeroPersonas" runat="server" CssClass="border p-2 w-full" TextMode="Number"
                        min="1" placeholder="N° personas" />
                    <asp:RequiredFieldValidator ID="rfvNumPers" runat="server" ControlToValidate="txtNumeroPersonas"
                        ErrorMessage="*" Display="Dynamic" CssClass="text-red-500 text-xs"
                        ValidationGroup="AdopStep2" />
                </div>
                <div>
                    <label class="block text-gray-700 mb-1">¿Hay niños?</label>
                    <asp:DropDownList ID="ddlHayNinos" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Sí" Value="Si" />
                        <asp:ListItem Text="No" Value="No" />
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="block text-gray-700 mb-1">¿Otras mascotas?</label>
                    <asp:DropDownList ID="ddlOtrasMascotas" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Sí" Value="Si" />
                        <asp:ListItem Text="No" Value="No" />
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="block text-gray-700 mb-1">¿Alergias?</label>
                    <asp:DropDownList ID="ddlAlergias" runat="server" CssClass="border p-2 w-full bg-white">
                        <asp:ListItem Text="Sí" Value="Si" />
                        <asp:ListItem Text="No" Value="No" />
                    </asp:DropDownList>
                </div>
            </div>

            <!-- BOTONES -->
            <div class="flex justify-center mt-10 gap-6">
                <asp:LinkButton ID="btnRegresar" runat="server"
                    CssClass="px-10 py-3 rounded-full border-2 border-[#1a4228] text-[#1a4228] font-bold text-center cursor-pointer hover:bg-[#d3f0dd] transition-colors"
                    OnClick="btnRegresar_Click" CausesValidation="false">
                    Regresar
                </asp:LinkButton>

                <asp:LinkButton ID="btnContinuar" runat="server"
                    CssClass="px-10 py-3 rounded-full font-extrabold text-center cursor-pointer transition-all uppercase tracking-widest"
                    Style="color: #e38424; background: rgba(227,132,36,.08); border: 1px solid #e38424; text-decoration: none !important;"
                    onmouseover="this.style.background='rgba(227,132,36,.14)'; this.style.borderColor='#e38424';"
                    onmouseout="this.style.background='rgba(227,132,36,.08)'; this.style.borderColor='#e38424';"
                    OnClick="btnContinuar_Click" ValidationGroup="AdopStep2">
    Continuar
                </asp:LinkButton>
            </div>
        </div>
    </asp:Content>
