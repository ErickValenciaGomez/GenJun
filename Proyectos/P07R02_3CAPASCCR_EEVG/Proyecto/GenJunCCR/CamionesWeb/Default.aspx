<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CamionesWeb._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        /* Contenedor del fondo animado */
        .truck-bg {
            position: relative;
            overflow: hidden;
            background-color: #fffaf0; /* Fondo naranja muy claro */
        }

        /* Los iconos de camiones moviéndose */
        .moving-truck {
            position: absolute;
            color: rgba(253, 126, 20, 0.15); /* Naranja muy tenue */
            font-size: 5rem;
            animation: drive linear infinite;
        }

        @keyframes drive {
            from { transform: translateX(-100px); }
            to { transform: translateX(100vw); }
        }

        .hero-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            position: relative;
            z-index: 10;
        }
    </style>

    <div class="truck-bg min-h-[70vh] flex items-center justify-center p-8 text-center">
        
        <!-- Elementos decorativos (Camiones animados) -->
        <i class="bi bi-truck moving-truck" style="top: 10%; animation-duration: 12s;"></i>
        <i class="bi bi-truck moving-truck" style="top: 40%; animation-duration: 18s; font-size: 3rem;"></i>
        <i class="bi bi-truck moving-truck" style="top: 70%; animation-duration: 25s; font-size: 4rem;"></i>

        <!-- Contenido principal -->
        <div class="hero-card p-10 max-w-3xl">
            <h1 class="text-5xl font-extrabold text-stone-800 tracking-tight mb-6">
                Gestión Inteligente de <span class="text-orange-600">Logística</span>
            </h1>
            <p class="text-xl text-stone-600 mb-8">
                Controla tu flota, gestiona a tus choferes y optimiza tus rutas en tiempo real desde una sola plataforma.
            </p>
            
            <div class="flex gap-4 justify-center">
                <a href="/Camiones" class="px-8 py-3 bg-orange-600 text-white rounded-xl font-bold hover:bg-orange-700 transition-all shadow-lg hover:shadow-orange-500/50 flex items-center gap-2">
                    <i class="bi bi-truck"></i> Ver Flota Activa
                </a>
            </div>
        </div>
    </div>
</asp:Content>