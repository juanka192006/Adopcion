<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProcAdop2.aspx.cs"
    Inherits="Proyecto_Integrador.Pages.Adopcion.ProcAdop2" %>

    <!DOCTYPE html>
    <html xmlns="http://www.w3.org/1999/xhtml">

    <head runat="server">
        <title>Solicitud de adopción - Paso 2</title>
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <script src="https://cdn.tailwindcss.com"></script>
    </head>

    <body>

        <form id="form1" runat="server">

            <div class="min-h-screen bg-[#d9d9d9] p-6">

                <div class="max-w-4xl mx-auto bg-white p-10 rounded shadow">

                    


                    <h1 class="text-2xl font-bold text-center mb-4">Solicitud de adopción responsable
                    </h1>


                    <p class="text-center text-gray-600 mb-8">
                        Estás a punto de continuar el proceso de adopción de
                        <span class="font-semibold">
                            <asp:Label ID="lblNombreMascota" runat="server" />
                        </span>
                    </p>

                    <!-- STEPPER (solo 1 en naranja) -->
                    <div class="flex items-center justify-center gap-6 mb-10">

                        <!-- Paso 1 (naranja) -->
                        <div class="w-10 h-10 rounded-full bg-[#ef8a2f] text-white flex items-center justify-center font-bold">
                            1
                        </div>

                        <!-- Línea 1-2 (gris) -->
                        <div class="w-24 h-1 bg-gray-300"></div>

                        <!-- Paso 2 (gris) -->
                        <div class="w-10 h-10 rounded-full bg-gray-300 text-black flex items-center justify-center font-bold">
                            2
                        </div>

                        <!-- Línea 2-3 (gris) -->
                        <div class="w-24 h-1 bg-gray-300"></div>

                        <!-- Paso 3 (gris) -->
                        <div class="w-10 h-10 rounded-full bg-gray-300 text-black flex items-center justify-center font-bold">
                            3
                        </div>

                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

                        <!-- TERMINOS -->
                        <div class="text-sm space-y-3">

                            <div>• La adopción es permanente y representa un compromiso de por vida.</div>
                            <div>• La mascota no puede ser abandonada ni entregada a terceros sin notificar al refugio.
                            </div>
                            <div>• El refugio podrá realizar visitas de seguimiento.</div>
                            <div>• La información proporcionada debe ser veraz.</div>
                            <div>• La mascota debe recibir atención veterinaria adecuada.</div>
                            <div>• Se debe garantizar alimentación, refugio y cuidados apropiados.</div>
                            <div>• El incumplimiento puede implicar el retiro de la mascota.</div>

                        </div>

                        <!-- IMAGEN -->
                        <div class="flex items-center justify-center">
                            <div class="w-64 h-64 border flex items-center justify-center overflow-hidden">
                                <asp:Image ID="imgMascota" runat="server" CssClass="w-full h-full object-cover" />
                            </div>
                        </div>

                    </div>

                    <!-- CHECKBOX FINAL -->
                    <div class="flex justify-center mt-10">

                        <div class="flex flex-col items-center gap-4">

                            <div class="flex items-center gap-2">
                                <asp:CheckBox ID="chkAceptar" runat="server" />
                                <span class="text-sm font-medium">Confirmo términos y condiciones</span>
                            </div>

                            <div class="flex gap-4">

                                <asp:LinkButton ID="btnCancelar" runat="server"
                                    CssClass="px-10 py-3 rounded-full border-2 border-[#1a4228] text-[#1a4228] font-bold text-center cursor-pointer hover:bg-[#d3f0dd] transition-colors"
                                    OnClick="btnCancelar_Click">
                Cancelar
                                </asp:LinkButton>

                                <asp:LinkButton ID="btnContinuar" runat="server"
                                    CssClass="px-10 py-3 rounded-full font-extrabold text-center cursor-pointer transition-all uppercase tracking-widest"
                                    Style="color: #e38424; background: rgba(227,132,36,.08); border: 1px solid #e38424; text-decoration: none !important;"
                                    onmouseover="this.style.background='rgba(227,132,36,.14)'; this.style.borderColor='#e38424';"
                                    onmouseout="this.style.background='rgba(227,132,36,.08)'; this.style.borderColor='#e38424';"
                                    OnClick="btnContinuar_Click">
    Continuar
                                </asp:LinkButton>

                            </div>

                        </div>

                    </div>


                </div>
            </div>

        </form>
    </body>

    </html>