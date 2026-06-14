<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CamionesWeb._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="relative flex flex-col items-center justify-center min-h-[60vh] bg-stone-50 p-8 text-center">
  <div id="hero-content" class="space-y-6">
    <h1 class="text-5xl font-extrabold text-stone-800 tracking-tight">
      Gestión Inteligente de <span class="text-orange-600">Logística</span>
    </h1>
    <p class="text-xl text-stone-600 max-w-2xl">
      Controla tu flota, gestiona a tus choferes y optimiza tus rutas en tiempo real desde una sola plataforma.
    </p>
    
    <div class="flex gap-4 justify-center mt-8">
      <a href="/Camiones" class="px-8 py-3 bg-orange-600 text-white rounded-lg font-semibold hover:bg-orange-700 transition-all shadow-lg hover:shadow-orange-500/30">
        Ver Flota Activa
      </a>
    </div>
  </div>
</div>

<style>
  #hero-content {
    animation: fadeInSlideUp 1s ease-out forwards;
  }
  
  @keyframes fadeInSlideUp {
    from {
      opacity: 0;
      transform: translateY(30px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }
</style>
    <script src="https://cdn.tailwindcss.com"></script>
</asp:Content>
