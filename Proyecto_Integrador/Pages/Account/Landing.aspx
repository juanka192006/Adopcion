<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Landing.aspx.cs" Inherits="Proyecto_Integrador.Pages.Account.Landing" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>AdoptaPet - Inicio</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        .hero-blob {
            border-radius: 40% 60% 70% 30% / 40% 50% 60% 50%;
        }
    </style>
</head>
<body class="bg-white text-[#1a4228] font-sans overflow-x-hidden">
    <form id="form1" runat="server">
        
        <!-- Header / Navbar -->
        <header class="w-full bg-[#f4f7f5] py-4 px-6 md:px-12 flex justify-between items-center fixed top-0 z-50">
            <!-- Logo -->
            <div class="flex items-center gap-2">
                <i class="fa-solid fa-paw text-[#ef8a2f] text-2xl"></i>
                <span class="text-2xl font-black tracking-tight text-[#1a4228]">AdoptaPet</span>
            </div>
            
            <!-- Center Links (Desktop) -->
            <nav class="hidden md:flex gap-8 font-semibold text-sm">
                <a href="#" class="text-[#75a882] hover:text-[#1a4228] transition-colors">Inicio</a>
                <a href="#" class="text-gray-500 hover:text-[#1a4228] transition-colors">Mascotas</a>
                <a href="#" class="text-gray-500 hover:text-[#1a4228] transition-colors">Refugios</a>
                <a href="#" class="text-gray-500 hover:text-[#1a4228] transition-colors">Contacto</a>
            </nav>
            
            <!-- Right Actions -->
            <div class="flex items-center gap-4">
                <a href="/Pages/Account/Login.aspx" class="font-bold text-sm text-[#1a4228] hover:text-[#75a882] transition-colors hidden sm:block">Iniciar Sesión</a>
                <a href="/Pages/Account/Register.aspx" class="bg-[#ef8a2f] text-white px-6 py-2 rounded-full font-bold text-sm hover:opacity-80 transition-opacity shadow-md">Registrarse</a>
            </div>
        </header>

        <!-- Main Content -->
        <main class="pt-24">
            
            <!-- Hero Section -->
            <section class="max-w-7xl mx-auto px-6 md:px-12 py-12 md:py-24 flex flex-col md:flex-row items-center gap-12">
                <!-- Text Content -->
                <div class="flex-1 space-y-6">
                    <h1 class="text-5xl md:text-6xl font-black leading-tight text-[#1a4228]">
                        Dale un hogar <br/> a tu nuevo <br/> mejor amigo
                    </h1>
                    <p class="text-gray-500 text-lg max-w-lg leading-relaxed">
                        Conectamos corazones dispuestos a dar amor con mascotas que buscan una segunda oportunidad. Encuentra perros y gatos de diversos refugios listos para llenar tu vida de alegría.
                    </p>
                    <div class="flex flex-wrap items-center gap-4 pt-4">
                        <a href="/Pages/Account/Login.aspx" class="bg-[#ef8a2f] text-white px-8 py-3.5 rounded-full font-bold text-lg hover:opacity-80 transition-opacity shadow-[0_4px_10px_rgba(239,138,47,0.4)]">
                            Ver Mascotas
                        </a>
                        <a href="/Pages/Account/Register.aspx" class="border-2 border-[#1a4228] text-[#1a4228] px-8 py-3 rounded-full font-bold text-lg hover:bg-[#d3f0dd] transition-colors">
                            Saber Más
                        </a>
                    </div>
                </div>
                
                <!-- Image/Graphic -->
                <div class="flex-1 relative flex justify-center items-center mt-10 md:mt-0">
                    <div class="absolute inset-0 bg-[#d3f0dd] hero-blob w-full h-full transform scale-90 -z-10"></div>
                    <div class="relative w-80 h-80 md:w-96 md:h-96 flex justify-center items-center">
                        <img src="https://images.unsplash.com/photo-1543466835-00a7907e9de1?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" alt="Dog" class="hero-blob object-cover w-full h-full border-4 border-white shadow-xl" />
                        
                        <!-- Floating small icons -->
                        <div class="absolute top-0 -left-6 bg-white p-3 rounded-full shadow-lg text-[#75a882] animate-bounce">
                            <i class="fa-solid fa-bone text-xl"></i>
                        </div>
                        <div class="absolute bottom-10 -right-6 bg-white p-4 rounded-full shadow-lg text-[#ef8a2f] animate-bounce" style="animation-delay: 500ms;">
                            <i class="fa-solid fa-paw text-2xl"></i>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Curvy Top divider for dark section -->
            <div class="w-full overflow-hidden leading-none mt-10">
                <svg viewBox="0 0 1200 120" preserveAspectRatio="none" class="relative block w-full h-16 md:h-24" style="fill: #1a4228;">
                    <path d="M321.39,56.44c58-10.79,114.16-30.13,172-41.86,82.39-16.72,168.19-17.73,250.45-.39C823.78,31,906.67,72,985.66,92.83c70.05,18.48,146.53,26.09,214.34,3V120H0V0C70.62,29.93,161.46,65.34,258.15,64.28,279.46,64.05,300.5,60.31,321.39,56.44Z"></path>
                </svg>
            </div>

            <!-- Features Section -->
            <section class="bg-[#1a4228] pt-12 pb-24 px-6 md:px-12 -mt-1">
                <div class="max-w-7xl mx-auto text-center">
                    <h2 class="text-3xl md:text-4xl font-black text-white mb-4">Mucho más que adopción de mascotas</h2>
                    <p class="text-[#c9e4d5] text-lg max-w-2xl mx-auto mb-16">
                        Nuestro compromiso va más allá de encontrarles una casa. Nos aseguramos de brindarte el soporte y las herramientas necesarias para que tanto tú como tu nueva mascota sean felices.
                    </p>
                    
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-8 text-left">
                        <!-- Card 1 -->
                        <div class="bg-white rounded-2xl p-8 shadow-xl transform transition hover:-translate-y-2">
                            <div class="w-14 h-14 bg-[#f4f7f5] rounded-full flex items-center justify-center mb-6 text-[#ef8a2f] text-2xl">
                                <i class="fa-solid fa-house-medical"></i>
                            </div>
                            <h3 class="text-xl font-bold text-[#1a4228] mb-3">Refugios Verificados</h3>
                            <p class="text-gray-500 text-sm leading-relaxed">
                                Trabajamos con refugios responsables garantizando la salud y el bienestar de cada animal bajo nuestro programa de adopción.
                            </p>
                        </div>
                        
                        <!-- Card 2 -->
                        <div class="bg-white rounded-2xl p-8 shadow-xl transform transition hover:-translate-y-2">
                            <div class="w-14 h-14 bg-[#f4f7f5] rounded-full flex items-center justify-center mb-6 text-[#75a882] text-2xl">
                                <i class="fa-solid fa-list-check"></i>
                            </div>
                            <h3 class="text-xl font-bold text-[#1a4228] mb-3">Proceso Guiado</h3>
                            <p class="text-gray-500 text-sm leading-relaxed">
                                Sigue de cerca tu solicitud de adopción, recibe feedback de los administradores y concreta la llegada de tu nueva mascota de manera ágil.
                            </p>
                        </div>
                        
                        <!-- Card 3 -->
                        <div class="bg-white rounded-2xl p-8 shadow-xl transform transition hover:-translate-y-2">
                            <div class="w-14 h-14 bg-[#f4f7f5] rounded-full flex items-center justify-center mb-6 text-[#ef8a2f] text-2xl">
                                <i class="fa-solid fa-shield-heart"></i>
                            </div>
                            <h3 class="text-xl font-bold text-[#1a4228] mb-3">Adopción Segura</h3>
                            <p class="text-gray-500 text-sm leading-relaxed">
                                Fomentamos la tenencia responsable asegurando que cada animal sea colocado en un lugar seguro que cuente con las condiciones idóneas para ellos.
                            </p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Curvy Bottom divider -->
            <div class="w-full overflow-hidden leading-none mb-12">
                <svg viewBox="0 0 1200 120" preserveAspectRatio="none" class="relative block w-full h-16 md:h-24" style="fill: #1a4228; transform: rotate(180deg);">
                    <path d="M321.39,56.44c58-10.79,114.16-30.13,172-41.86,82.39-16.72,168.19-17.73,250.45-.39C823.78,31,906.67,72,985.66,92.83c70.05,18.48,146.53,26.09,214.34,3V120H0V0C70.62,29.93,161.46,65.34,258.15,64.28,279.46,64.05,300.5,60.31,321.39,56.44Z"></path>
                </svg>
            </div>

            <!-- Split Info Section -->
            <section class="max-w-7xl mx-auto px-6 md:px-12 py-12 mb-20 lg:mb-32">
                <div class="flex flex-col lg:flex-row bg-[#f4f7f5] rounded-3xl overflow-hidden shadow-sm">
                    <!-- Left Side (White/Light) -->
                    <div class="flex-1 bg-white p-10 md:p-16 flex flex-col justify-center relative">
                        <div class="absolute -top-10 -left-10 w-40 h-40 bg-[#d3f0dd] rounded-full opacity-50"></div>
                        
                        <h2 class="text-3xl font-black text-[#1a4228] mb-6 relative z-10">Listos para ser integrados a tu familia</h2>
                        <p class="text-gray-500 mb-8 relative z-10 font-medium">
                            Antes de habilitarlos para la adopción, nos preocupamos por la salud inicial de nuestras mascotas:
                        </p>
                        <ul class="space-y-4 relative z-10">
                            <li class="flex items-center gap-3">
                                <div class="w-6 h-6 rounded-full bg-[#ef8a2f] flex justify-center items-center text-white text-[10px]">
                                    <i class="fa-solid fa-check"></i>
                                </div>
                                <span class="font-bold text-[#1a4228]">Desparasitación y Vacunación al día</span>
                            </li>
                            <li class="flex items-center gap-3">
                                <div class="w-6 h-6 rounded-full bg-[#ef8a2f] flex justify-center items-center text-white text-[10px]">
                                    <i class="fa-solid fa-check"></i>
                                </div>
                                <span class="font-bold text-[#1a4228]">Evaluación de salud</span>
                            </li>
                            <li class="flex items-center gap-3">
                                <div class="w-6 h-6 rounded-full bg-[#ef8a2f] flex justify-center items-center text-white text-[10px]">
                                    <i class="fa-solid fa-check"></i>
                                </div>
                                <span class="font-bold text-[#1a4228]">Esterilización (en la mayoría de los casos)</span>
                            </li>
                        </ul>
                    </div>
                    
                    <!-- Right Side (Mint/Greenish) -->
                    <div class="flex-1 bg-[#d3f0dd] p-10 md:p-16 flex flex-col justify-center relative overflow-hidden">
                        <div class="absolute -bottom-10 -right-10 text-[#75a882] opacity-30 text-[10rem]">
                            <i class="fa-solid fa-paw"></i>
                        </div>
                        
                        <h2 class="text-3xl font-black text-[#1a4228] mb-6 relative z-10">¿Cómo postular a una adopción?</h2>
                        <p class="text-[#1a4228] font-medium mb-8 leading-relaxed relative z-10">
                            Regístrate en nuestra plataforma, navega el catálogo de mascotas disponibles y llena el formulario de adopción. Evaluaremos si tu entorno es ideal para la mascota y te responderemos a la brevedad.
                        </p>
                        <div class="mt-auto relative z-10">
                            <a href="/Pages/Account/Register.aspx" class="inline-flex items-center bg-[#1a4228] text-white px-8 py-3.5 rounded-full font-bold hover:bg-[#112d1a] transition-colors shadow-lg shadow-green-900/20">
                                Comenzar ahora <i class="fa-solid fa-arrow-right ml-2 mt-0.5"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </section>

        </main>

        <!-- Footer -->
        <footer class="bg-[#1a4228] pt-16 pb-8 px-6 md:px-12 rounded-t-[3rem] mt-auto">
            <div class="max-w-7xl mx-auto flex flex-col md:flex-row justify-between gap-12 border-b border-[#2d5c3e] pb-10">
                <div class="flex-1 max-w-sm">
                    <div class="flex items-center gap-2 mb-6">
                        <div class="w-10 h-10 bg-[#ef8a2f] rounded-full flex justify-center items-center text-white text-xl">
                            <i class="fa-solid fa-paw"></i>
                        </div>
                        <span class="text-2xl font-black text-white tracking-tight">AdoptaPet</span>
                    </div>
                    <p class="text-[#c9e4d5] text-sm leading-relaxed mb-6 font-medium">
                        Nuestra misión es conectar animales rescatados de refugios con familias amorosas, fomentando la tenencia responsable en todo el país.
                    </p>
                    <div class="flex gap-4">
                        <a href="#" class="w-10 h-10 rounded-full bg-[#2d5c3e] flex items-center justify-center text-white hover:bg-[#75a882] transition-colors"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#" class="w-10 h-10 rounded-full bg-[#2d5c3e] flex items-center justify-center text-white hover:bg-[#75a882] transition-colors"><i class="fa-brands fa-instagram"></i></a>
                        <a href="#" class="w-10 h-10 rounded-full bg-[#2d5c3e] flex items-center justify-center text-white hover:bg-[#75a882] transition-colors"><i class="fa-brands fa-x-twitter"></i></a>
                    </div>
                </div>
                
                <div class="flex gap-16 flex-wrap">
                    <div>
                        <h4 class="text-white font-bold mb-6 tracking-wider">Enlaces</h4>
                        <ul class="space-y-3 text-[#c9e4d5] text-sm font-medium">
                            <li><a href="#" class="hover:text-white transition-colors">Inicio</a></li>
                            <li><a href="/Pages/Account/Login.aspx" class="hover:text-white transition-colors">Ver Mascotas</a></li>
                            <li><a href="/Pages/Account/Login.aspx" class="hover:text-white transition-colors">Refugios</a></li>
                            <li><a href="/Pages/Account/Login.aspx" class="hover:text-white transition-colors">Iniciar Sesión</a></li>
                        </ul>
                    </div>
                    <div>
                        <h4 class="text-white font-bold mb-6 tracking-wider">Legal</h4>
                        <ul class="space-y-3 text-[#c9e4d5] text-sm font-medium">
                            <li><a href="#" class="hover:text-white transition-colors">Términos de servicio</a></li>
                            <li><a href="#" class="hover:text-white transition-colors">Políticas de privacidad</a></li>
                            <li><a href="#" class="hover:text-white transition-colors">Preguntas frecuentes</a></li>
                        </ul>
                    </div>
                    <div>
                        <h4 class="text-white font-bold mb-6 tracking-wider">Contacto</h4>
                        <ul class="space-y-3 text-[#c9e4d5] text-sm font-medium">
                            <li class="flex items-center gap-2"><i class="fa-solid fa-envelope text-[#75a882]"></i> hola@adoptapet.com</li>
                            <li class="flex items-center gap-2"><i class="fa-solid fa-phone text-[#75a882]"></i> +1 234 567 890</li>
                            <li class="flex items-center gap-2 mt-4">
                                <a href="/Pages/Account/Register.aspx" class="text-[#ef8a2f] font-bold hover:underline">Regístrate ahora &rarr;</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
            
            <div class="max-w-7xl mx-auto pt-6 text-center md:text-left flex flex-col md:flex-row justify-between items-center text-[#75a882] text-xs font-semibold">
                <p>&copy; <%= DateTime.Now.Year %> AdoptaPet. Todos los derechos reservados.</p>
                <div class="flex gap-4 mt-4 md:mt-0">
                    <a href="#" class="hover:text-white transition-colors">Términos</a>
                    <a href="#" class="hover:text-white transition-colors">Privacidad</a>
                    <a href="#" class="hover:text-white transition-colors">Cookies</a>
                </div>
            </div>
        </footer>

    </form>
</body>
</html>
