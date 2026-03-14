<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs"
  Inherits="Proyecto_Integrador.Pages.Account.Register" %>

  <!DOCTYPE html>
  <html xmlns="http://www.w3.org/1999/xhtml">

  <head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet" />

    <title>Crear cuenta - Adopta un Peludo</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
      body {
        font-family: 'Outfit', sans-serif;
      }

      :root {
        --c-primary: #74ab8c;
        --c-card: #cae6d7;
        --c-secondary: #d4f3e2;
        --c-accent: #e38424;
        --c-text: #193b29;
        --c-muted: #c4c4c4;
        --c-bg: #f5f5f5;
      }

      .input-field {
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

      .input-field:focus {
        box-shadow: 0 0 0 3px rgba(116, 171, 140, 0.15);
        border-color: var(--c-primary);
      }

      .input-label {
        display: block;
        font-size: 0.65rem;
        font-weight: 800;
        color: var(--c-primary);
        text-transform: uppercase;
        letter-spacing: 0.1em;
        margin-bottom: 0.25rem;
        margin-left: 0.25rem;
      }
    </style>
  </head>

  <body class="bg-[var(--c-bg)] text-[var(--c-text)]">
    <form id="form1" runat="server">
      <div class="min-h-screen flex items-center justify-center p-4 sm:p-8">
        <div
          class="w-full max-w-xl bg-white p-8 sm:p-12 rounded-[2rem] shadow-sm border border-gray-100 flex flex-col items-center relative">

          <!-- Cancel / Back Button positioned on the top-left -->
          <a href="Login.aspx" class="absolute top-6 left-6 flex items-center gap-2 text-[var(--c-primary)] font-bold hover:bg-[var(--c-secondary)] px-3 py-1.5 rounded-full transition-colors text-sm">
            <i class="fa-solid fa-arrow-left"></i>
            Regresar
          </a>

          <!-- Header Logo -->
          <div class="flex items-center gap-2 mb-4">
            <div class="w-8 h-8 rounded-lg flex items-center justify-center"
              style="background: rgba(116,171,140,.18); border: 1px solid rgba(116,171,140,.20);">
              <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none"
                stroke="var(--c-text)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 14c2.5 0 6 1.4 6 4.2 0 1.2-1 2.3-2.6 2.3H8.6C7 20.5 6 19.4 6 18.2 6 15.4 9.5 14 12 14Z" />
                <path d="M8 10.5c0 1.1-.7 2-1.6 2S5 11.6 5 10.5s.7-2 1.4-2S8 9.4 8 10.5Z" />
                <path d="M13 9.5c0 1.1-.7 2-1.5 2S10 10.6 10 9.5s.7-2 1.5-2S13 8.4 13 9.5Z" />
                <path d="M19 10.5c0 1.1-.7 2-1.6 2S16 11.6 16 10.5s.7-2 1.4-2S19 9.4 19 10.5Z" />
              </svg>
            </div>
            <span class="font-bold text-sm tracking-tight text-[var(--c-text)]">Adopta un Peludo</span>
          </div>

          <!-- Title & Subtitle -->
          <h1 class="text-3xl font-extrabold text-[var(--c-text)] mb-1 text-center tracking-tight">Crear cuenta</h1>
          <p class="text-xs font-semibold text-gray-400 mb-8 text-center">Adoptante o Refugio</p>

          <asp:Label ID="lblMsg" runat="server"
            CssClass="text-xs font-bold text-red-500 bg-red-50 px-4 py-2 rounded-lg w-full text-center border border-red-100 mb-6"
            Visible="false"></asp:Label>

          <div class="w-full space-y-5">

            <!-- Fila 1 -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="input-label">Nombres</label>
                <asp:TextBox ID="txtNombre" runat="server" placeholder="Juan" CssClass="input-field" />
              </div>
              <div>
                <label class="input-label">Apellidos</label>
                <asp:TextBox ID="txtApellido" runat="server" placeholder="Pérez" CssClass="input-field" />
              </div>
            </div>

            <!-- Fila 2 -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="input-label">Correo</label>
                <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" placeholder="correo@ejemplo.com"
                  CssClass="input-field" />
              </div>
              <div>
                <label class="input-label">Teléfono</label>
                <asp:TextBox ID="txtTelefono" runat="server" placeholder="09..." CssClass="input-field" />
              </div>
            </div>

            <!-- Fila 3 -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="input-label">Contraseña</label>
                <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Mín. 8 caracteres"
                  CssClass="input-field" />
              </div>
              <div>
                <label class="input-label">Confirmar contraseña</label>
                <asp:TextBox ID="txtPass2" runat="server" TextMode="Password" placeholder="Repite"
                  CssClass="input-field" />
              </div>
            </div>

            <!-- Fila 4 -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="input-label">Identificación</label>
                <asp:TextBox ID="txtCedula" runat="server" MaxLength="10" placeholder="Cédula" CssClass="input-field" />
              </div>
              <div>
                <label class="input-label">Ciudad</label>
                <asp:DropDownList ID="ddlCiudad" runat="server" CssClass="input-field">
                  <asp:ListItem Text="Selecciona" Value="" />
                  <asp:ListItem Text="Quito" Value="Quito" />
                  <asp:ListItem Text="Guayaquil" Value="Guayaquil" />
                  <asp:ListItem Text="Cuenca" Value="Cuenca" />
                </asp:DropDownList>
              </div>
            </div>

            <!-- Fila 5: Foto de Perfil -->
            <div>
              <label class="input-label">Foto de perfil (Opcional)</label>
              <div class="flex items-center gap-4 bg-gray-50/50 p-3 rounded-2xl border border-gray-100">
                <div
                  class="relative w-16 h-16 rounded-full overflow-hidden shadow-sm bg-white border border-gray-200 flex-shrink-0 flex items-center justify-center">
                  <img id="imgPreview" src="/Images/default-avatar.png" alt="Preview"
                    class="w-full h-full object-cover" />
                </div>
                <div class="flex-1">
                  <label class="cursor-pointer group">
                    <div class="flex items-center gap-2 bg-[var(--c-primary)] text-white px-4 py-2 rounded-full text-xs font-bold transition-all hover:bg-[#5b8a6f] w-fit shadow-sm">
                      <i class="fa-solid fa-cloud-arrow-up"></i>
                      <span>Examinar...</span>
                    </div>
                    <asp:FileUpload ID="fuFotoPerfil" runat="server" onchange="previewImage(this); updateFileName(this, 'lblFileName')"
                      CssClass="hidden" style="display: none;" />
                  </label>
                  <p id="lblFileName" class="text-[10px] text-gray-500 mt-1 font-medium pl-1 italic">Sin archivo seleccionado</p>
                </div>
              </div>
            </div>

            <!-- Fila 6 removed to hardcode ADOPTANTE in backend -->

            <!-- Términos -->
            <div class="flex items-center gap-2 pt-2 pl-1">
              <input id="chkTerminos" runat="server" type="checkbox"
                class="w-4 h-4 rounded border-gray-300 text-[var(--c-primary)] focus:ring-[var(--c-primary)] cursor-pointer" />
              <label for="chkTerminos" class="text-xs text-gray-500 font-semibold cursor-pointer">He leído y acepto los
                <a href="#" class="text-[var(--c-primary)] hover:underline">términos y condiciones</a>.</label>
            </div>

            <!-- Button -->
            <div class="pt-4">
              <asp:Button ID="btnRegister" runat="server" Text="Crear cuenta"
                CssClass="w-full py-3.5 rounded-xl text-white font-extrabold text-sm transition-all cursor-pointer shadow-sm"
                Style="background-color: var(--c-primary);"
                onmouseover="this.style.boxShadow='0 8px 20px rgba(116,171,140,0.3)';"
                onmouseout="this.style.boxShadow='0 1px 2px 0 rgba(0, 0, 0, 0.05)';" OnClick="btnRegister_Click" />
            </div>

          </div>

          <!-- Footer Divider & Link -->
          <div class="w-full mt-6 text-center pb-2">
            <p class="text-sm font-semibold text-gray-600 inline-block">
              ¿Ya tienes cuenta?
              <a href="Login.aspx" class="text-[var(--c-text)] font-extrabold hover:underline ml-1">Ingresar</a>
            </p>
          </div>

        </div>
      </div>
    </form>

    <script>
      function previewImage(input) {
        if (input.files && input.files[0]) {
          var reader = new FileReader();
          reader.onload = function (e) {
            document.getElementById('imgPreview').src = e.target.result;
          };
          reader.readAsDataURL(input.files[0]);
        }
      }

      function updateFileName(input, targetId) {
        const label = document.getElementById(targetId);
        if (input.files && input.files.length > 0) {
          label.textContent = input.files[0].name;
          label.classList.remove('text-gray-500');
          label.classList.add('text-[var(--c-primary)]');
        } else {
          label.textContent = "Sin archivo seleccionado";
          label.classList.add('text-gray-500');
          label.classList.remove('text-[var(--c-primary)]');
        }
      }
    </script>
  </body>

  </html>