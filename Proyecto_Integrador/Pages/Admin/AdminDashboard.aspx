<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Pages/Admin/AdminMaster.Master"
    CodeBehind="AdminDashboard.aspx.cs"
    Inherits="Proyecto_Integrador.Pages.Admin.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

  <!-- Header -->
  <header class="h-20 bg-white border-b border-gray-200 flex items-center justify-between px-8 shadow-sm">
    <div class="text-2xl font-bold text-[#1a4228]">Dashboard General</div>
  </header>

  <main class="p-8 space-y-8">

    <!-- FILA 1: Usuarios / Empleados / Administradores -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">

      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Usuarios</div>
            <div class="w-12 h-12 rounded-full bg-[#d3f0dd] text-[#75a882] flex items-center justify-center text-xl">
              <i class="fa-solid fa-users"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblUsuarios" runat="server" Text="0" />
        </div>
      </div>

      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Representantes</div>
            <div class="w-12 h-12 rounded-full bg-[#d3f0dd] text-[#75a882] flex items-center justify-center text-xl">
               <i class="fa-solid fa-user-group"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblRepresentantes" runat="server" Text="0" />
        </div>
      </div>

      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Administradores</div>
            <div class="w-12 h-12 rounded-full bg-[#d3f0dd] text-[#75a882] flex items-center justify-center text-xl">
               <i class="fa-solid fa-user-shield"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblAdministradores" runat="server" Text="0" />
        </div>
      </div>

    </div>

    <!-- FILA 2: Mascotas / Aprobadas / Rechazadas -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">

      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Mascotas</div>
            <div class="w-12 h-12 rounded-full bg-[#ef8a2f]/10 text-[#ef8a2f] flex items-center justify-center text-xl">
              <i class="fa-solid fa-paw"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblMascotas" runat="server" Text="0" />
        </div>
      </div>

      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Solicitudes Aprobadas</div>
            <div class="w-12 h-12 rounded-full bg-[#d3f0dd] text-[#75a882] flex items-center justify-center text-xl">
              <i class="fa-solid fa-circle-check"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblAprobadas" runat="server" Text="0" />
        </div>
      </div>

      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Solicitudes Rechazadas</div>
            <div class="w-12 h-12 rounded-full bg-red-100 text-red-500 flex items-center justify-center text-xl">
              <i class="fa-solid fa-circle-xmark"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblRechazadas" runat="server" Text="0" />
        </div>
      </div>

    </div>

    <!-- FILA 3: Refugios (una sola card) -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
      
      <div class="bg-white rounded-xl p-6 flex flex-col justify-between shadow-sm border border-gray-100 hover:shadow-md transition-shadow md:col-span-1">
        <div class="flex items-center justify-between mb-4">
            <div class="text-sm font-bold text-gray-500 uppercase tracking-wider">Refugios</div>
            <div class="w-12 h-12 rounded-full bg-[#ef8a2f]/10 text-[#ef8a2f] flex items-center justify-center text-xl">
              <i class="fa-solid fa-house-chimney"></i>
            </div>
        </div>
        <div class="text-4xl font-extrabold text-[#1a4228]">
          <asp:Label ID="lblRefugios" runat="server" Text="0" />
        </div>
      </div>

    </div>

  </main>

</asp:Content>
