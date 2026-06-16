<%@ Page Title="Contacto" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="CamionesWeb.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .contact-hero {
            background-color: #ea4c2a;
            color: white;
            padding: 2.5rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 4px 15px rgba(253, 126, 20, 0.3);
        }

        .contact-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: transform 0.2s;
            height: 100%;
        }

            .contact-card:hover {
                transform: translateY(-5px);
            }

        .icon-box {
            color: #ea4c2a;
            font-size: 2.5rem;
            display: block;
            margin-bottom: 10px;
        }

        .contact-card h5 {
            color: #333;
        }

        .contact-card a {
            color: #ea4c2a;
            text-decoration: none;
            font-weight: bold;
        }

            .contact-card a:hover {
                text-decoration: underline;
            }
    </style>

    <main aria-labelledby="title" class="container mt-4">
        <div class="contact-hero text-center">
            <h2 id="title">Contacto</h2>
            <p class="lead">Información del Desarrollador</p>
        </div>

        <div class="row g-4">
            <!-- Nombre -->
            <div class="col-md-6">
                <div class="card p-4 contact-card text-center">
                    <i class="bi bi-person-badge icon-box"></i>
                    <h5>Desarrollador</h5>
                    <p class="text-muted">Erick Eduardo Valencia Gómez</p>
                </div>
            </div>

            <!-- Proyecto -->
            <div class="col-md-6">
                <div class="card p-4 contact-card text-center">
                    <i class="bi bi-briefcase icon-box"></i>
                    <h5>Proyecto / Institución</h5>
                    <p class="text-muted">TR Network - Junio 2026</p>
                </div>
            </div>

            <!-- Teléfono -->
            <div class="col-md-4">
                <div class="card p-4 contact-card text-center">
                    <i class="bi bi-telephone icon-box"></i>
                    <h5>Móvil</h5>
                    <p class="text-muted">332 56 16 999</p>
                </div>
            </div>

            <!-- Correo -->
            <div class="col-md-4">
                <div class="card p-4 contact-card text-center">
                    <i class="bi bi-envelope-at icon-box"></i>
                    <h5>Email</h5>
                    <a href="mailto:erickvalenciagomez@gmail.com">erickvalenciagomez@gmail.com</a>
                </div>
            </div>

            <!-- Github -->
            <div class="col-md-4">
                <div class="card p-4 contact-card text-center">
                    <i class="bi bi-github icon-box"></i>
                    <h5>GitHub</h5>
                    <a href="https://github.com/ErickValenciaGomez" target="_blank">Visitar Perfil</a>
                </div>
            </div>
        </div>
    </main>

</asp:Content>
