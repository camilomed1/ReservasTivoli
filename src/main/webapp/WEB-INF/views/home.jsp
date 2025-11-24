<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 22/11/2025
  Time: 11:24 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tivoli Reservas - Sistema de Gestión Residencial</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">
</head>
<body>

<!-- Hero -->
<section class="hero-section">
    <div class="container hero-content">
        <div class="row align-items-center">
            <div class="col-lg-10 mx-auto text-center">
                <h1 class="hero-title">
                    <i class="bi bi-building"></i> Tivoli Reservas
                </h1>
                <p class="hero-subtitle">
                    Sistema integral de gestión de reservas para conjuntos residenciales.<br>
                    Reserva espacios comunes de forma rápida, fácil y segura.
                </p>
                <div class="mt-4">
                    <a href="${pageContext.request.contextPath}/login" class="btn-hero btn-hero-primary">
                        <i class="bi bi-box-arrow-in-right me-2"></i>Iniciar Sesión
                    </a>
                    <a href="#features" class="btn-hero btn-hero-secondary">
                        <i class="bi bi-info-circle me-2"></i>Conocer Más
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features -->
<section class="features-section" id="features">
    <div class="container">
        <h2 class="section-title">Funcionalidades</h2>
        <p class="section-subtitle">Todo lo que necesitas para gestionar tu conjunto residencial</p>

        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <h3 class="feature-title">Reservas en Línea</h3>
                    <p class="feature-description">
                        Reserva espacios 24/7 desde cualquier dispositivo de forma rápida y sencilla
                    </p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="bi bi-clock-history"></i>
                    </div>
                    <h3 class="feature-title">Disponibilidad Real</h3>
                    <p class="feature-description">
                        Consulta disponibilidad en tiempo real y evita conflictos de horarios
                    </p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="bi bi-shield-check"></i>
                    </div>
                    <h3 class="feature-title">Seguro y Confiable</h3>
                    <p class="feature-description">
                        Autenticación OAuth2 y encriptación de datos para tu tranquilidad
                    </p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="bi bi-phone"></i>
                    </div>
                    <h3 class="feature-title">Multidispositivo</h3>
                    <p class="feature-description">
                        Accede desde computador, tablet o celular con diseño responsive
                    </p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="bi bi-people"></i>
                    </div>
                    <h3 class="feature-title">Gestión Completa</h3>
                    <p class="feature-description">
                        Administra residentes, roles y permisos de forma centralizada
                    </p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="bi bi-graph-up"></i>
                    </div>
                    <h3 class="feature-title">Reportes Visuales</h3>
                    <p class="feature-description">
                        Calendarios interactivos
                    </p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- About -->
<section class="about-section" id="about">
    <div class="container">
        <h2 class="section-title">Acerca de Tivoli Reservas</h2>
        <p class="about-text text-center">
            Plataforma web moderna para la gestión integral de reservas de espacios comunes
            en el conjunto residencial altos de tivoli. Permite a los residentes reservar canchas, piscinas,
            salones y más de manera ágil y transparente.
        </p>

        <div class="row g-4 mt-3">
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <h4 class="stats-title">Rápido</h4>
                    <p class="stats-text">Reserva en menos de 1 minuto</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon">
                        <i class="bi bi-stars"></i>
                    </div>
                    <h4 class="stats-title">Intuitivo</h4>
                    <p class="stats-text">Interfaz fácil de usar</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon">
                        <i class="bi bi-shield-fill-check"></i>
                    </div>
                    <h4 class="stats-title">Seguro</h4>
                    <p class="stats-text">Datos protegidos</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- CTA -->
<section class="cta-section">
    <div class="container">
        <h2 class="cta-title">¿Listo para comenzar?</h2>
        <p class="cta-text">
            Únete y disfruta de una forma más fácil de gestionar reservas
        </p>
        <a href="${pageContext.request.contextPath}/login" class="btn btn-light btn-lg px-5 py-3">
            <i class="bi bi-box-arrow-in-right me-2"></i>Acceder Ahora
        </a>
    </div>
</section>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <p class="footer-title mb-2">Tivoli Reservas</p>
        <p class="mb-1">Sistema de Gestión Residencial - 2025</p>
        <p class="mb-0">
            <small>Spring Boot • Spring Security • PostgreSQL</small>
        </p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            document.querySelector(this.getAttribute('href')).scrollIntoView({
                behavior: 'smooth'
            });
        });
    });
</script>

</body>
</html>

