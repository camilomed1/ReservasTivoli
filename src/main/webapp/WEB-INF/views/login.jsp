<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 16/11/2025
  Time: 9:09 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - Tivoli Reservas</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">
</head>

<body class="auth-page">

<div class="auth-container">
    <!-- Back to home -->
    <div class="back-link" style="text-align: center; margin-bottom: 20px;">
        <a href="${pageContext.request.contextPath}/" style="color: var(--text-light); text-decoration: none; font-size: 0.9rem; display: inline-flex; align-items: center; gap: 6px;">
            <i class="bi bi-arrow-left"></i> Volver al inicio
        </a>
    </div>

    <div class="auth-card">
        <!-- Header -->
        <div class="auth-header">
            <div class="auth-logo">
                <i class="bi bi-building"></i>
            </div>
            <h1 class="auth-title">Bienvenido</h1>
            <p class="auth-subtitle">Ingresa a Tivoli Reservas</p>
        </div>

        <!-- Alerts -->
        <c:if test="${param.error == 'true'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-x-circle-fill"></i>
                <strong>Error:</strong> Email o contraseña incorrectos
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${param.error == 'oauth2'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <strong>Error con Google:</strong> Tu email no está registrado en el sistema
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${param.logout == 'true'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill"></i>
                Sesión cerrada correctamente
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${param.registered == 'true'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill"></i>
                ¡Registro exitoso! Ya puedes iniciar sesión
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Form -->
        <form action="${pageContext.request.contextPath}/perform-login" method="post">
            <div class="mb-3">
                <label for="email" class="form-label">Correo electrónico</label>
                <input type="email"
                       class="form-control"
                       id="email"
                       name="email"
                       placeholder="tu@email.com"
                       required
                       autofocus>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Contraseña</label>
                <input type="password"
                       class="form-control"
                       id="password"
                       name="password"
                       placeholder="••••••••"
                       required>
            </div>

            <button type="submit" class="btn-primary-custom w-100 mb-3">
                <i class="bi bi-box-arrow-in-right"></i>
                Iniciar Sesión
            </button>
        </form>

        <!-- Divider -->
        <div class="divider">
            <span>o continuar con</span>
        </div>

        <!-- Google Button -->
        <a href="${pageContext.request.contextPath}/oauth2/authorization/google"
           class="btn-secondary-custom w-100"
           style="margin-bottom: 20px;">
            <img src="https://www.google.com/favicon.ico" width="20" alt="Google">
            Google
        </a>

        <!-- Info Box -->
        <div class="info-box">
            <i class="bi bi-info-circle-fill"></i>
            Solo puedes usar Google si tu email ya está registrado en el sistema
        </div>

        <!-- Footer -->
        <div class="auth-footer">
            ¿No tienes cuenta?
            <a href="${pageContext.request.contextPath}/register">
                Regístrate aquí
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
