<%@ Page Title="Mi Perfil" Language="C#" MasterPageFile="~/Pages/User/UserMaster.Master" AutoEventWireup="true"
    CodeBehind="MiPerfil.aspx.cs" Inherits="Proyecto_Integrador.Pages.User.MiPerfil" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
            .profile-input {
                width: 100%;
                padding: 0.75rem 1rem;
                border-radius: 12px;
                border: 1px solid rgba(116, 171, 140, 0.2);
                background: #ffffff;
                color: var(--c-text);
                font-size: 0.875rem;
                outline: none;
                transition: all 0.2s ease;
            }

            .profile-input:focus {
                box-shadow: 0 0 0 3px rgba(116, 171, 140, 0.15);
                border-color: var(--c-primary);
            }

            .profile-label {
                display: block;
                font-size: 0.65rem;
                font-weight: 800;
                color: var(--c-primary);
                text-transform: uppercase;
                letter-spacing: 0.1em;
                margin-bottom: 0.25rem;
                margin-left: 0.25rem;
            }

            .profile-card {
                background: white;
                border-radius: 2rem;
                padding: 2rem;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03);
                border: 1px solid rgba(116, 171, 140, 0.1);
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
        <div class="flex items-center gap-3">
            <h1 class="text-3xl font-extrabold text-[var(--c-text)] tracking-tight">Configuración del Perfil</h1>
            <span
                class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-xs font-bold tracking-widest uppercase">Activo</span>
        </div>
        <p class="text-sm text-gray-400 font-semibold mt-1">Gestiona tu información personal y foto de perfil</p>
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <div class="max-w-4xl mx-auto space-y-6">

            <asp:Label ID="lblMsg" runat="server"
                CssClass="block w-full text-center px-4 py-3 rounded-xl text-sm font-bold mb-4" Visible="false">
            </asp:Label>

            <div class="profile-card flex flex-col md:flex-row gap-8 items-start">

                <!-- Columna Izquierda: Foto de Perfil -->
                <div class="w-full md:w-1/3 flex flex-col items-center">
                    <div
                        class="relative w-40 h-40 mb-4 rounded-full overflow-hidden border-4 border-white shadow-lg ring-4 ring-[var(--c-secondary)]">
                        <asp:Image ID="imgPerfil" runat="server" ImageUrl="~/Images/default-avatar.png"
                            CssClass="object-cover w-full h-full" />
                    </div>

                    <label class="profile-label text-center w-full mt-2">Nueva foto de perfil</label>
                    <label class="cursor-pointer group w-full mt-2">
                        <div class="flex items-center justify-center gap-2 bg-[var(--c-primary)] text-white px-4 py-2 rounded-full text-xs font-bold transition-all hover:bg-[#5b8a6f] shadow-sm">
                            <i class="fa-solid fa-cloud-arrow-up"></i>
                            <span>Seleccionar archivo...</span>
                        </div>
                        <asp:FileUpload ID="fuFotoPerfil" runat="server" onchange="updateFileName(this, 'lblFileName')"
                            CssClass="hidden" style="display: none;" />
                    </label>
                    <p id="lblFileName" class="text-[10px] text-gray-400 text-center mt-2 italic font-medium">Sin archivo seleccionado</p>
                    <p class="text-[10px] text-gray-400 text-center mt-1">Formatos permitidos: JPG, PNG. Opcional.</p>
                </div>

                <!-- Columna Derecha: Formulario -->
                <div class="w-full md:w-2/3 space-y-5">

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label class="profile-label">Nombres</label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="profile-input"
                                placeholder="Tus nombres" />
                        </div>
                        <div>
                            <label class="profile-label">Apellidos</label>
                            <asp:TextBox ID="txtApellido" runat="server" CssClass="profile-input"
                                placeholder="Tus apellidos" />
                        </div>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label class="profile-label">Correo Electrónico</label>
                            <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" CssClass="profile-input"
                                placeholder="correo@ejemplo.com" />
                        </div>
                        <div>
                            <label class="profile-label">Teléfono</label>
                            <asp:TextBox ID="txtTelefono" runat="server" CssClass="profile-input"
                                placeholder="Tu número de teléfono" />
                        </div>
                    </div>

                    <div>
                        <label class="profile-label">Dirección</label>
                        <asp:TextBox ID="txtDireccion" runat="server" CssClass="profile-input"
                            placeholder="Calle, Ciudad, Provincia" />
                    </div>

                    <div class="pt-4 border-t border-gray-100">
                        <p class="text-xs font-bold text-gray-400 uppercase tracking-widest mb-4">Seguridad</p>

                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                            <div>
                                <label class="profile-label">Nueva Contraseña (Opcional)</label>
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                                    CssClass="profile-input" placeholder="Mínimo 6 caracteres" />
                            </div>
                            <div>
                                <label class="profile-label">Confirmar Contraseña</label>
                                <asp:TextBox ID="txtConfirmarPass" runat="server" TextMode="Password"
                                    CssClass="profile-input" placeholder="Repite la contraseña" />
                            </div>
                        </div>
                        <p class="text-[10px] text-gray-400 mt-2">Déjalo en blanco si no deseas cambiar tu contraseña.
                        </p>
                    </div>

                    <div class="pt-6 flex justify-end gap-3">
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar Cambios"
                            CssClass="px-6 py-3 rounded-xl text-white font-extrabold text-sm transition-all cursor-pointer shadow-sm"
                            Style="background-color: var(--c-primary);"
                            onmouseover="this.style.boxShadow='0 8px 20px rgba(116,171,140,0.3)';"
                            onmouseout="this.style.boxShadow='0 1px 2px 0 rgba(0, 0, 0, 0.05)';"
                            OnClick="btnGuardar_Click" />
                    </div>
                </div>
            </div>
        </div>
    </asp:Content>

    <asp:Content ID="Content4" ContentPlaceHolderID="FooterContent" runat="server">
        <script>
            function updateFileName(input, targetId) {
                const label = document.getElementById(targetId);
                if (input.files && input.files.length > 0) {
                    label.textContent = input.files[0].name;
                    label.classList.remove('text-gray-400');
                    label.classList.add('text-[var(--c-primary)]');
                } else {
                    label.textContent = "Sin archivo seleccionado";
                    label.classList.add('text-gray-400');
                    label.classList.remove('text-[var(--c-primary)]');
                }
            }
        </script>
    </asp:Content>