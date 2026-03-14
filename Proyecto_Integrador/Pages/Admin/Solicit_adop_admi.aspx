<%@ Page Title="Gestión de Solicitudes" Language="C#" MasterPageFile="~/Pages/Admin/AdminMaster.Master"
    AutoEventWireup="true" CodeBehind="Solicit_adop_admi.aspx.cs"
    Inherits="Proyecto_Integrador.Pages.Admin.Solicit_adop_admi" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <div class="p-8 bg-[#f4f7f5] min-h-screen">
            <h2 class="text-3xl font-bold mb-8 text-[#1a4228]">Solicitudes de Adopción</h2>

            <div class="flex flex-col lg:flex-row gap-8">
                <!-- ✅ Lista de Solicitudes -->
                <div class="flex-1 bg-white p-8 rounded-xl shadow-sm border border-gray-100">
                    <h3 class="font-bold text-xl mb-6 border-b border-gray-100 pb-3 text-[#1a4228]">Solicitudes Pendientes</h3>
                    <div class="overflow-x-auto">
                        <asp:GridView ID="gvSolicitudes" runat="server" AutoGenerateColumns="False"
                            CssClass="w-full text-left border-collapse" OnRowCommand="gvSolicitudes_RowCommand"
                            DataKeyNames="id_solicitud" GridLines="None">
                            
                            <HeaderStyle CssClass="bg-[#75a882] text-white" />
                            <RowStyle CssClass="border-b border-gray-100 hover:bg-gray-50 transition-colors" />

                            <Columns>
                                <asp:BoundField DataField="id_solicitud" HeaderText="ID" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tl-lg" />
                                <asp:BoundField DataField="NombreUsuario" HeaderText="Adoptante" ItemStyle-CssClass="p-4 font-bold text-gray-800" HeaderStyle-CssClass="p-4" />
                                <asp:BoundField DataField="NombreMascota" HeaderText="Mascota" ItemStyle-CssClass="p-4 text-gray-700" HeaderStyle-CssClass="p-4" />
                                <asp:BoundField DataField="estado" HeaderText="Estado" ItemStyle-CssClass="p-4 font-bold text-[#ef8a2f]" HeaderStyle-CssClass="p-4" />
                                <asp:TemplateField HeaderText="Acciones" ItemStyle-CssClass="p-4" HeaderStyle-CssClass="p-4 rounded-tr-lg">
                                    <ItemTemplate>
                                        <asp:Button runat="server" CommandName="VerDetalle"
                                            CommandArgument='<%# Eval("id_solicitud") %>' Text="Ver Detalles"
                                            CssClass="bg-[rgba(117,168,130,0.1)] border border-[#75a882] text-[#75a882] px-4 py-1.5 rounded-full hover:bg-[rgba(117,168,130,0.2)] transition-colors cursor-pointer text-xs font-bold" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <!-- ✅ Detalle de Solicitud (Panel lateral) -->
                <div id="pnlDetalle" runat="server" visible="false"
                    class="w-full lg:w-96 bg-white p-8 rounded-xl shadow-sm border border-gray-100 border-t-4 border-t-[#ef8a2f]">
                    <div class="flex justify-between items-center mb-8 border-b border-gray-100 pb-3">
                        <h3 class="font-bold text-xl text-[#1a4228]">Detalles de la Solicitud</h3>
                        <asp:LinkButton ID="btnClose" runat="server" OnClick="btnClose_Click"
                            CssClass="text-gray-400 hover:text-red-500 transition-colors">
                            <i class="fa-solid fa-xmark text-xl"></i>
                        </asp:LinkButton>
                    </div>

                    <div class="space-y-8">
                        <!-- Datos Adoptante -->
                        <div class="bg-gray-50 p-4 rounded-xl border border-gray-100">
                            <h4 class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mb-3">Información del Adoptante</h4>
                            <p class="text-base font-bold text-[#1a4228] mb-1">
                                <asp:Literal ID="litNombreAdoptante" runat="server" />
                            </p>
                            <div class="text-sm text-gray-600 space-y-1">
                                <p><i class="fa-solid fa-id-card w-5 text-center text-gray-400"></i> <asp:Literal ID="litCedula" runat="server" /></p>
                                <p><i class="fa-solid fa-phone w-5 text-center text-gray-400"></i> <asp:Literal ID="litContacto" runat="server" /></p>
                                <p class="italic text-xs mt-2"><i class="fa-solid fa-location-dot w-5 text-center text-gray-400"></i> <asp:Literal ID="litDireccion" runat="server" /></p>
                            </div>
                        </div>

                        <!-- Datos Mascota -->
                        <div>
                            <h4 class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mb-2">Mascota en Proceso</h4>
                            <p class="text-lg font-bold text-[#ef8a2f] flex items-center gap-2">
                                <i class="fa-solid fa-paw"></i>
                                <asp:Literal ID="litNombreMascota" runat="server" />
                            </p>
                        </div>

                        <!-- Datos Hogar -->
                        <div class="bg-[#d3f0dd]/30 p-4 rounded-xl border border-[#d3f0dd]">
                            <h4 class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mb-3">Entorno del Hogar</h4>
                            <div class="grid grid-cols-2 gap-y-3 gap-x-2 text-xs text-[#1a4228] font-medium">
                                <p class="flex items-center gap-2"><i class="fa-solid fa-house text-[#75a882]"></i> <asp:Literal ID="litTipoViv" runat="server" /></p>
                                <p class="flex items-center gap-2"><i class="fa-solid fa-ruler-combined text-[#75a882]"></i> <asp:Literal ID="litTamano" runat="server" /></p>
                                <p class="flex items-center gap-2"><i class="fa-solid fa-tree text-[#75a882]"></i> Patio: <asp:Literal ID="litPatio" runat="server" /></p>
                                <p class="flex items-center gap-2"><i class="fa-solid fa-lock text-[#75a882]"></i> Seguro: <asp:Literal ID="litSeguro" runat="server" /></p>
                            </div>
                        </div>

                        <!-- Documentos -->
                        <div>
                            <h4 class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mb-3">Documentación Cargada</h4>
                            <div class="space-y-3">
                                <asp:Repeater ID="rptDocs" runat="server">
                                    <ItemTemplate>
                                        <div class="flex items-center justify-between p-3 bg-white rounded-lg border border-gray-200 shadow-sm text-xs group hover:border-[#75a882] transition-colors">
                                            <span class="font-bold capitalize text-gray-700">
                                                <i class="fa-regular fa-file-lines mr-2 text-gray-400 group-hover:text-[#75a882]"></i>
                                                <%# Eval("tipo").ToString().Replace("_", " " ) %>
                                            </span>
                                            <a href='<%# ResolveUrl(Eval("archivo_url").ToString()) %>' target="_blank"
                                                class="text-[#ef8a2f] hover:underline font-bold flex items-center gap-1">
                                                Ver <i class="fa-solid fa-arrow-up-right-from-square text-[10px]"></i>
                                            </a>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>

                        <!-- Botones de Acción -->
                        <div class="pt-6 border-t border-gray-100 flex flex-col gap-3">
                            <asp:LinkButton ID="btnAceptar" runat="server" OnClick="btnAceptar_Click"
                                ValidationGroup="AdminAction"
                                CssClass="w-full bg-[#ef8a2f] text-white py-3.5 rounded-full font-bold text-sm text-center hover:opacity-80 transition-opacity shadow-[0_4px_10px_rgba(239,138,47,0.3)] cursor-pointer">
                                Aprobar Solicitud
                            </asp:LinkButton>
                            
                            <asp:LinkButton ID="btnRechazar" runat="server" OnClick="btnRechazar_Click"
                                ValidationGroup="AdminAction"
                                CssClass="w-full bg-white border-2 border-red-500 text-red-500 py-3 rounded-full font-bold text-sm text-center hover:bg-red-50 transition-colors cursor-pointer">
                                Rechazar Solicitud
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </asp:Content>