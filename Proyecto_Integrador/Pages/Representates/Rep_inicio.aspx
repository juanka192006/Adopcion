<%@ Page Title="Dashboard Representante - Adopta un Peludo" Language="C#" MasterPageFile="~/Pages/Representates/RepresentantesMaster.Master" AutoEventWireup="true" CodeBehind="Rep_inicio.aspx.cs" Inherits="Proyecto_Integrador.Pages.Representates.Rep_inicio" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <style>
        body { font-family: 'Outfit', sans-serif; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="max-w-7xl mx-auto">
        
        <!-- Header Section -->
        <div class="mb-10">
            <h1 class="text-3xl font-black mb-2 flex items-center gap-3">
                <asp:Literal ID="litRefugioNombre" runat="server" Text="Mi Refugio"></asp:Literal>
                <span class="text-sm bg-[#d3f0dd] text-[#1a4228] px-3 py-1 rounded-full font-bold">Activo</span>
            </h1>
            <p class="text-gray-500 font-medium">Aquí tienes un resumen del estado actual y actividad de las mascotas a tu cargo.</p>
        </div>

        <!-- Stats Grid -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-10">
            
            <!-- Card 1: Total Mascotas -->
            <div class="bg-white rounded-2xl p-6 shadow-sm border border-gray-100 flex flex-col pt-8 relative overflow-hidden group">
                <div class="absolute top-0 right-0 w-24 h-24 bg-[#f4f7f5] rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div class="text-[#75a882] text-3xl mb-4 relative z-10"><i class="fa-solid fa-dog"></i></div>
                <div class="text-4xl font-black text-[#1a4228] relative z-10">
                    <asp:Label ID="lblTotalMascotas" runat="server" Text="0"></asp:Label>
                </div>
                <div class="text-sm text-gray-400 font-semibold mt-1 relative z-10">Mascotas en el refugio</div>
            </div>

            <!-- Card 2: Adopciones Mensuales -->
            <div class="bg-white rounded-2xl p-6 shadow-sm border border-gray-100 flex flex-col pt-8 relative overflow-hidden group">
                <div class="absolute top-0 right-0 w-24 h-24 bg-[#f4f7f5] rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div class="text-[#ef8a2f] text-3xl mb-4 relative z-10"><i class="fa-solid fa-house-chimney-heart"></i></div>
                <div class="text-4xl font-black text-[#1a4228] relative z-10">
                    <asp:Label ID="lblAdopciones" runat="server" Text="0"></asp:Label>
                </div>
                <div class="text-sm text-gray-400 font-semibold mt-1 relative z-10">Adopciones (Últ. Mes)</div>
            </div>

            <!-- Card 3: Solicitudes Pendientes -->
            <div class="bg-white rounded-2xl p-6 shadow-sm border border-[rgba(239,138,47,0.3)] flex flex-col pt-8 relative overflow-hidden group">
                <div class="absolute top-0 right-0 w-24 h-24 bg-[rgba(239,138,47,0.1)] rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div class="text-red-500 text-3xl mb-4 relative z-10">
                    <i class="fa-solid fa-envelope-open-text"></i>
                    <span class="absolute top-0 right-0 flex h-3 w-3 -mr-1 -mt-1">
                      <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-red-400 opacity-75"></span>
                      <span class="relative inline-flex rounded-full h-3 w-3 bg-red-500"></span>
                    </span>
                </div>
                <div class="text-4xl font-black text-[#1a4228] relative z-10">
                    <asp:Label ID="lblPendientes" runat="server" Text="0"></asp:Label>
                </div>
                <div class="text-sm text-gray-400 font-semibold mt-1 relative z-10">Solicitudes por revisar</div>
            </div>

            <!-- Card 4: Capacidad del Refugio -->
            <div class="bg-white rounded-2xl p-6 shadow-sm border border-gray-100 flex flex-col justify-between pt-8 relative overflow-hidden group">
                <div class="absolute top-0 right-0 w-24 h-24 bg-[#f4f7f5] rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div>
                    <div class="text-[#75a882] text-3xl mb-4 relative z-10"><i class="fa-solid fa-chart-pie"></i></div>
                    <div class="text-4xl font-black text-[#1a4228] relative z-10">
                        <asp:Label ID="lblPorcentajeOcupado" runat="server" Text="0"></asp:Label>%
                    </div>
                </div>
                <div class="w-full bg-gray-100 rounded-full h-2.5 mt-4 mb-1">
                    <div id="barCapacidad" runat="server" class="bg-[#ef8a2f] h-2.5 rounded-full" style="width: 0%"></div>
                </div>
                <div class="text-xs text-gray-400 font-semibold text-right">Ocupación del refugio</div>
            </div>
            
        </div>
    </div>
</asp:Content>
