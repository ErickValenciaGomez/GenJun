<%@ Page Title="Acerca de" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="CamionesWeb.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .hero-section {
            background-color: #ea4c2a;
            color: white;
            padding: 3rem 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 4px 15px rgba(253, 126, 20, 0.3);
        }

        .tech-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }

            .tech-card:hover {
                transform: translateY(-5px);
            }

        .icon-box {
            color: #ea4c2a;
            font-size: 2rem;
        }
    </style>

    <main aria-labelledby="title" class="container mt-4">
        <div class="hero-section text-center">
            <h2 id="title">Acerca de la Aplicación</h2>
            <p class="lead">Sistema integral para la logística de transporte</p>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card p-4 h-100 tech-card text-center">
                    <i class="bi bi-diagram-3 icon-box"></i>
                    <h5 class="mt-3">Arquitectura</h5>
                    <p class="text-muted">FullStack de N Capas</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card p-4 h-100 tech-card text-center">
                    <i class="bi bi-code-square icon-box"></i>
                    <h5 class="mt-3">Framework</h5>
                    <p class="text-muted">ASP.NET Web Forms</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card p-4 h-100 tech-card text-center">
                    <i class="bi bi-database icon-box"></i>
                    <h5 class="mt-3">Base de Datos</h5>
                    <p class="text-muted">Microsoft SQL Server</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card p-4 h-100 tech-card text-center">
                    <i class="bi bi-window-stack icon-box"></i>
                    <h5 class="mt-3">FrontEnd</h5>
                    <p class="text-muted">Bootstrap, Modernizr, HTML5, CSS3, Vanilla JavaScript</p>
                </div>
            </div>
        </div>
    </main>

</asp:Content>
