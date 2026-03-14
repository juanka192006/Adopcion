<%@ Page Language="C#" MasterPageFile="~/Pages/User/UserMaster.Master" AutoEventWireup="true" 
    CodeBehind="ProcAdop4.aspx.cs" Inherits="Proyecto_Integrador.Pages.Adopcion.ProcAdop4" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Documentación Requerida
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="max-w-5xl mx-auto bg-white p-10 rounded shadow">

        <!-- STEPPER (1, 2, 3 en naranja) -->
        <div class="flex items-center justify-center gap-6 mb-12">
            <asp:LinkButton ID="btnStep1" runat="server" OnClick="btnStep1_Click"
                CssClass="w-12 h-12 rounded-full bg-[#ef8a2f] text-white flex items-center justify-center font-bold text-xl hover:opacity-80 transition-opacity cursor-pointer">
                1
            </asp:LinkButton>

            <div class="w-32 h-1 bg-[#ef8a2f]"></div>

            <asp:LinkButton ID="btnStep2" runat="server" OnClick="btnStep2_Click"
                CssClass="w-12 h-12 rounded-full bg-[#ef8a2f] text-white flex items-center justify-center font-bold text-xl hover:opacity-80 transition-opacity cursor-pointer">
                2
            </asp:LinkButton>

            <div class="w-32 h-1 bg-[#ef8a2f]"></div>

            <asp:LinkButton ID="btnStep3" runat="server" OnClick="btnStep3_Click"
                CssClass="w-12 h-12 rounded-full bg-[#ef8a2f] text-white flex items-center justify-center font-bold text-xl hover:opacity-80 transition-opacity cursor-pointer">
                3
            </asp:LinkButton>
        </div>

        <h1 class="text-3xl font-bold text-center mb-4">Documentación requerida</h1>
        <p class="text-center text-gray-600 mb-12 text-lg">
            Estos documentos serán revisados únicamente por el refugio
        </p>

        <div class="flex flex-col lg:flex-row gap-12 items-start justify-between">

            <!-- DOCUMENTOS OBLIGATORIOS -->
            <div class="flex-1 w-full">
                <h2 class="text-2xl font-bold mb-8">Documentos obligatorios</h2>

                <div class="space-y-6">

                    <!-- Cédula Frente -->
                    <div class="flex items-center justify-between p-4 border rounded-lg hover:bg-gray-50 transition-colors">
                        <div class="flex items-center gap-4">
                            <span class="text-xl">🪪</span>
                            <div>
                                <p class="font-bold">Cédula de identidad (Frontal)</p>
                                <p class="text-xs text-gray-500">Max 5MB, PDF o imagen</p>
                            </div>
                        </div>
                        <div class="flex items-center gap-3">
                            <asp:Label ID="lblStatusCedulaF" runat="server" Text="Pendiente"
                                CssClass="text-xs text-gray-400 italic" />
                            <asp:FileUpload ID="fuCedulaF" runat="server" CssClass="hidden"
                                onchange="clickHiddenButton('btnUploadCedulaF')" />
                            <button type="button"
                                onclick="document.getElementById('<%= fuCedulaF.ClientID %>').click()"
                                class="px-4 py-1.5 rounded-md border-2 font-bold text-xs transition-colors"
                                style="border-color:#1a4228; color:#1a4228;"
                                onmouseover="this.style.background='#d3f0dd'"
                                onmouseout="this.style.background='transparent'">
                                Subir
                            </button>
                            <asp:Button ID="btnUploadCedulaF" runat="server" OnClick="UploadDoc_Click"
                                CommandArgument="CEDULA_FRENTE" Style="display:none;" />
                        </div>
                    </div>

                    <!-- Cédula Posterior -->
                    <div class="flex items-center justify-between p-4 border rounded-lg hover:bg-gray-50 transition-colors">
                        <div class="flex items-center gap-4">
                            <span class="text-xl">🪪</span>
                            <div>
                                <p class="font-bold">Cédula de identidad (Posterior)</p>
                                <p class="text-xs text-gray-500">Max 5MB, PDF o imagen</p>
                            </div>
                        </div>
                        <div class="flex items-center gap-3">
                            <asp:Label ID="lblStatusCedulaP" runat="server" Text="Pendiente"
                                CssClass="text-xs text-gray-400 italic" />
                            <asp:FileUpload ID="fuCedulaP" runat="server" CssClass="hidden"
                                onchange="clickHiddenButton('btnUploadCedulaP')" />
                            <button type="button"
                                onclick="document.getElementById('<%= fuCedulaP.ClientID %>').click()"
                                class="px-4 py-1.5 rounded-md border-2 font-bold text-xs transition-colors"
                                style="border-color:#1a4228; color:#1a4228;"
                                onmouseover="this.style.background='#d3f0dd'"
                                onmouseout="this.style.background='transparent'">
                                Subir
                            </button>
                            <asp:Button ID="btnUploadCedulaP" runat="server" OnClick="UploadDoc_Click"
                                CommandArgument="CEDULA_DORSO" Style="display:none;" />
                        </div>
                    </div>

                    <!-- Planilla -->
                    <div class="flex items-center justify-between p-4 border rounded-lg hover:bg-gray-50 transition-colors">
                        <div class="flex items-center gap-4">
                            <span class="text-xl">📄</span>
                            <div>
                                <p class="font-bold">Planilla de servicio básico</p>
                                <p class="text-xs text-gray-500">Luz o agua, max 3 meses</p>
                            </div>
                        </div>
                        <div class="flex items-center gap-3">
                            <asp:Label ID="lblStatusPlanilla" runat="server" Text="Pendiente"
                                CssClass="text-xs text-gray-400 italic" />
                            <asp:FileUpload ID="fuPlanilla" runat="server" CssClass="hidden"
                                onchange="clickHiddenButton('btnUploadPlanilla')" />
                            <button type="button"
                                onclick="document.getElementById('<%= fuPlanilla.ClientID %>').click()"
                                class="px-4 py-1.5 rounded-md border-2 font-bold text-xs transition-colors"
                                style="border-color:#1a4228; color:#1a4228;"
                                onmouseover="this.style.background='#d3f0dd'"
                                onmouseout="this.style.background='transparent'">
                                Subir
                            </button>
                            <asp:Button ID="btnUploadPlanilla" runat="server" OnClick="UploadDoc_Click"
                                CommandArgument="PLANILLA_SERVICIO" Style="display:none;" />
                        </div>
                    </div>

                    <!-- Hogar -->
                    <div class="flex items-center justify-between p-4 border rounded-lg hover:bg-gray-50 transition-colors">
                        <div class="flex items-center gap-4">
                            <span class="text-xl">🏠</span>
                            <div>
                                <p class="font-bold">Fotos o video del hogar</p>
                                <p class="text-xs text-gray-500">Mp4, jpg, png. Max 10Mb</p>
                            </div>
                        </div>
                        <div class="flex items-center gap-3">
                            <asp:Label ID="lblStatusHogar" runat="server" Text="Pendiente"
                                CssClass="text-xs text-gray-400 italic" />
                            <asp:FileUpload ID="fuHogar" runat="server" CssClass="hidden"
                                onchange="clickHiddenButton('btnUploadHogar')" />
                            <button type="button"
                                onclick="document.getElementById('<%= fuHogar.ClientID %>').click()"
                                class="px-4 py-1.5 rounded-md border-2 font-bold text-xs transition-colors"
                                style="border-color:#1a4228; color:#1a4228;"
                                onmouseover="this.style.background='#d3f0dd'"
                                onmouseout="this.style.background='transparent'">
                                Subir
                            </button>
                            <asp:Button ID="btnUploadHogar" runat="server" OnClick="UploadDoc_Click"
                                CommandArgument="HOGAR" Style="display:none;" />
                        </div>
                    </div>

                </div>
            </div>

            <!-- LISTA DE ARCHIVOS CARGADOS -->
            <div class="w-full lg:w-80 bg-gray-50 p-6 rounded-xl min-h-[300px] border shadow-sm">
                <h3 class="font-bold mb-4 text-gray-700 border-b pb-2">Archivos listos:</h3>
                <ul class="space-y-3 text-gray-800 font-medium">
                    <asp:Literal ID="litFilesList" runat="server"
                        Text="<li class='text-gray-400 text-xs italic'>Ningún archivo seleccionado</li>" />
                </ul>
            </div>

        </div>

        <!-- NOTA AL PIE -->
        <div class="mt-16 flex items-center justify-center gap-3 text-gray-600 font-medium">
            <span>🚛</span>
            <p>Tus documentos no serán visibles públicamente ni compartidos con terceros.</p>
        </div>

        <!-- BOTONES FINALES -->
        <div class="flex justify-center items-center mt-12 gap-6">
            <asp:LinkButton ID="btnRegresar" runat="server" OnClick="btnRegresar_Click"
                CssClass="px-10 py-3 rounded-full border-2 border-[#1a4228] text-[#1a4228] font-bold text-center cursor-pointer hover:bg-[#d3f0dd] transition-colors">
                Regresar
            </asp:LinkButton>

            <asp:LinkButton ID="btnEnviar" runat="server" OnClick="btnEnviar_Click"
                CssClass="px-10 py-3 rounded-full font-extrabold text-center cursor-pointer transition-all uppercase tracking-widest"
                Style="color:#e38424; background:rgba(227,132,36,.08); border:1px solid #e38424; text-decoration:none !important;"
                onmouseover="this.style.background='rgba(227,132,36,.14)'; this.style.borderColor='#e38424';"
                onmouseout="this.style.background='rgba(227,132,36,.08)'; this.style.borderColor='#e38424';">
                Enviar solicitud
            </asp:LinkButton>
        </div>

    </div>

    <script type="text/javascript">
        function clickHiddenButton(btnId) {
            const btn = document.getElementById('<%= btnUploadCedulaF.ClientID %>'.replace('btnUploadCedulaF', btnId));
            if (btn) btn.click();
        }
    </script>
</asp:Content>