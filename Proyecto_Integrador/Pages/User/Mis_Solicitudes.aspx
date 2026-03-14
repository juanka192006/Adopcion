<%@ Page Title="Mis Solicitudes" Language="C#" MasterPageFile="~/Pages/User/UserMaster.Master" AutoEventWireup="true"
    CodeBehind="Mis_Solicitudes.aspx.cs" Inherits="Proyecto_Integrador.Pages.User.Mis_Solicitudes" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        Mis Solicitudes
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="max-w-4xl mx-auto py-8">
            <h2 class="text-3xl font-extrabold text-[#1a4228] mb-8">Mis Solicitudes de Adopción</h2>

            <asp:Repeater ID="rptSolicitudes" runat="server">
                <ItemTemplate>
                    <!-- Card Solicitud -->
                    <div
                        class="bg-white/80 backdrop-blur-md border border-white/20 rounded-2xl p-6 mb-6 shadow-xl transition-all hover:shadow-2xl hover:scale-[1.01]">
                        <div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
                            <div>
                                <p class="text-sm font-bold text-gray-400 uppercase tracking-widest">Solicitud #<%#
                                        Eval("IdSolicitud") %>
                                </p>
                                <h3 class="text-2xl font-bold text-gray-800">Candidato: <span class="text-[#75a882]">
                                        <%# Eval("NombreMascota") %>
                                    </span></h3>
                                <p class="text-xs text-gray-500 mt-1">Fecha de envío: <%#
                                        Eval("FechaSolicitud", "{0:dd MMM yyyy}" ) %>
                                </p>
                            </div>

                            <div class="flex items-center gap-3">
                                <span class='px-4 py-1.5 rounded-full text-xs font-black uppercase tracking-widest shadow-sm
                                <%# Eval("Estado").ToString() == "APROBADA" ? "bg-green-100 text-green-700 ring-1 ring-green-600/20" : 
                                    Eval("Estado").ToString() == "RECHAZADA" ? "bg-red-100 text-red-700 ring-1 ring-red-600/20" : 
                                    "bg-yellow-100 text-yellow-700 ring-1 ring-yellow-600/20" %>'>
                                    <%# Eval("Estado") %>
                                </span>
                            </div>
                        </div>

                        <!-- Notificación de Aprobación -->
                        <asp:PlaceHolder runat="server" Visible='<%# Eval("Estado").ToString() == "APROBADA" %>'>
                            <div class="mt-6 p-4 bg-green-50/50 border-l-4 border-green-500 rounded-r-xl">
                                <div class="flex items-center gap-3">
                                    <span class="text-2xl">🎉</span>
                                    <div>
                                        <p class="text-green-800 font-bold text-sm italic">¡Felicidades! Tu solicitud ha
                                            sido aceptada.</p>
                                        <p class="text-green-700 text-xs mt-1">
                                            Debes acercarte al refugio para conocer a tu nuevo amigo el día:
                                            <span class="font-black underline">
                                                <%# Eval("FechaRetiro", "{0:dddd, dd de MMMM}" ) %>
                                            </span>.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </asp:PlaceHolder>

                        <!-- Mensaje de Rechazo (Opcional) -->
                        <asp:PlaceHolder runat="server" Visible='<%# Eval("Estado").ToString() == "RECHAZADA" %>'>
                            <div class="mt-4 p-4 bg-gray-50/50 border-l-4 border-gray-400 rounded-r-xl">
                                <p class="text-gray-600 text-xs italic">Lo sentimos, esta solicitud no fue aprobada. ¡No
                                    te rindas, hay más mascotas esperando!</p>
                            </div>
                        </asp:PlaceHolder>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:PlaceHolder ID="pnlSinSolicitudes" runat="server" Visible="false">
                <div
                    class="text-center py-12 bg-white/50 backdrop-blur-sm rounded-3xl border-2 border-dashed border-gray-300">
                    <p class="text-4xl mb-4">🐾</p>
                    <p class="text-gray-500 font-medium">Aún no has realizado ninguna solicitud de adopción.</p>
                    <a href="UserFeed.aspx" class="mt-4 inline-block text-[#75a882] hover:underline font-bold">¡Empieza
                        a buscar ahora!</a>
                </div>
            </asp:PlaceHolder>
        </div>
    </asp:Content>