<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RecoverPassword.aspx.cs"
  Inherits="Proyecto_Integrador.Pages.Account.RecoverPassword" %>

  <!DOCTYPE html>
  <html xmlns="http://www.w3.org/1999/xhtml">

  <head runat="server">
    <title>Recuperar contraseña</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
  </head>

  <body>
    <form id="form1" runat="server">

      <div class="min-h-screen bg-[#d3f0dd] flex items-center justify-center p-8">
        <div class="w-full max-w-lg bg-[#c9e4d5] p-10 rounded-2xl shadow-xl flex flex-col items-center">

          <h1 class="text-4xl font-bold text-[#1a4228] mb-8 text-center">Recuperar contraseña</h1>

          <asp:Label ID="lblMsg" runat="server" CssClass="block text-sm mb-4 text-red-600 text-center"></asp:Label>

          <div class="w-full space-y-6">
            <div>
              <asp:TextBox ID="txtUser" runat="server"
                CssClass="w-full px-5 py-3.5 rounded-xl border border-gray-200 outline-none focus:border-[#75a882] focus:ring-1 focus:ring-[#75a882] bg-white text-[#1b3e2b] shadow-sm text-sm"
                placeholder="Correo o cédula (ej: usuario@gmail.com o 0102030405)" />
            </div>

            <div class="flex justify-center mt-4">
              <asp:Button ID="btnSend" runat="server" Text="Enviar contraseña"
                CssClass="px-14 py-3 rounded-full bg-[#ef8a2f] hover:bg-[#d97c2a] transition-colors text-white font-bold text-lg text-center cursor-pointer shadow-[0_4px_10px_rgba(239,138,47,0.4)]"
                OnClick="btnSend_Click" />
            </div>

            <div class="mt-8 text-center text-sm font-semibold text-gray-400">
                <a href="Login.aspx" class="hover:text-[#ef8a2f] transition-colors"><i class="fa-solid fa-arrow-left mr-1"></i> Volver al inicio de sesión</a>
            </div>
          </div>

          <p class="text-xs text-gray-600 mt-8 text-center px-4">
            Nota: por seguridad, si la cuenta existe se enviará un correo con una contraseña temporal.
          </p>
        </div>
      </div>

    </form>
  </body>

  </html>