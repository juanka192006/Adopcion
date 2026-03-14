<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs"
  Inherits="Proyecto_Integrador.Pages.Account.Login" %>

  <!DOCTYPE html>
  <html xmlns="http://www.w3.org/1999/xhtml">

  <head runat="server">
    <title>Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
  </head>

  <body>
    <form id="form1" runat="server">

      <div class="min-h-screen grid grid-cols-1 md:grid-cols-2">
        <!-- Left Column: Login Form -->
        <div class="bg-[#dce9df] flex flex-col justify-center items-center p-8 relative">
          <div class="w-full max-w-sm flex flex-col items-center">

            <h1 class="text-[40px] font-bold text-[#1b3e2b] mb-8 text-center tracking-tight">Bienvenido</h1>

            <asp:Label ID="lblMsg" runat="server"
              CssClass="block text-xs font-semibold text-[#d93c3c] text-center mb-6"></asp:Label>

            <div class="w-full space-y-4">
              <!-- Correo -->
              <asp:TextBox ID="txtUser" runat="server" placeholder="admin@adopcion.com"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />

              <!-- Contraseña -->
              <div class="relative w-full">
                <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Contraseña"
                  CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-400 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm" />
              </div>

              <!-- Checkbox -->
              <div class="flex items-center px-1 mb-6 mt-2">
                <input id="chkRemember" runat="server" type="checkbox"
                  class="w-4 h-4 rounded border-gray-300 text-[#75a882] focus:ring-[#75a882] bg-white translate-y-[1px]" />
                <label for="chkRemember" class="ml-2 text-[13px] text-[#2c533c] font-medium">Recordar credenciales</label>
              </div>

              <!-- Button -->
              <div class="flex justify-center mt-2 mb-8">
                <asp:Button ID="btnLogin" runat="server" Text="Ingresar"
                  CssClass="px-14 py-3 rounded-full bg-[#ef8a2f] hover:bg-[#d97c2a] transition-colors text-white font-bold text-lg text-center cursor-pointer shadow-[0_4px_10px_rgba(239,138,47,0.4)]"
                  OnClick="btnLogin_Click" />
              </div>
            </div>

            <div class="mt-4 text-center flex flex-col items-center justify-center space-y-3 w-full">
              <a href="RecoverPassword.aspx" class="text-[13px] text-[#1b3e2b] font-bold hover:text-[#75a882] transition-colors">
                ¿Olvidaste tu contraseña?
              </a>
              <a href="Register.aspx" class="text-[13px] text-[#1b3e2b] font-bold hover:text-[#75a882] transition-colors">
                Regístrate
              </a>
            </div>

          </div>
        </div>

        <!-- Right Column: Illustration -->
        <div class="hidden md:flex relative bg-[#e2ebd9] items-center justify-center overflow-hidden">
          <img src="../../Images/login_illustration.png" alt="Adopta un amigo"
            class="absolute inset-0 w-full h-full object-cover object-bottom" />

          <div class="absolute top-[8%] flex flex-col items-center justify-center w-full z-10 drop-shadow-md">
            <h2 class="text-6xl font-extrabold text-[#d27546] tracking-wide mb-1"
              style="font-family: 'Comic Sans MS', 'Chalkboard SE', 'Marker Felt', sans-serif;">&hearts; ADOPTA</h2>
            <h2 class="text-5xl font-extrabold text-[#3a6e81] tracking-wide mb-2"
              style="font-family: 'Comic Sans MS', 'Chalkboard SE', 'Marker Felt', sans-serif;">un amigo</h2>
            <h2 class="text-5xl font-extrabold text-[#537e50] tracking-wide flex items-center gap-2"
              style="font-family: 'Comic Sans MS', 'Chalkboard SE', 'Marker Felt', sans-serif;">
              NO COMPRES <span class="text-[#d27546] text-4xl">&hearts;</span>
            </h2>
          </div>
        </div>
      </div>

    </form>
  </body>

  </html>