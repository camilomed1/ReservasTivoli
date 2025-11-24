<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 16/11/2025
  Time: 9:10 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin - Tivoli Reservas</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
            <i class="bi bi-shield-check"></i>
            Tivoli Admin
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                        <i class="bi bi-people"></i> Usuarios
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/spaces">
                        <i class="bi bi-grid"></i> Espacios
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/bookings">
                        <i class="bi bi-calendar-check"></i> Reservas
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/calendar">
                        <i class="bi bi-calendar-event"></i> Calendario
                    </a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-3">
                <span class="navbar-text">
                    <i class="bi bi-person-circle"></i> ${user}
                </span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-logout btn-sm">
                    <i class="bi bi-box-arrow-right"></i> Salir
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- Content -->
<div class="dashboard-container">

    <!-- Header -->
    <div class="dashboard-header">
        <h1 class="dashboard-title">
            <i class="bi bi-speedometer2"></i>
            Panel Administrativo
        </h1>
        <p class="dashboard-subtitle">Gestión completa del conjunto residencial</p>
    </div>

    <!-- Stats Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon primary">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div class="stat-number">${totalUsers}</div>
                <div class="stat-label">Usuarios Registrados</div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon success">
                    <i class="bi bi-building"></i>
                </div>
                <div class="stat-number">${totalSpaces}</div>
                <div class="stat-label">Espacios Disponibles</div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon info">
                    <i class="bi bi-calendar-check"></i>
                </div>
                <div class="stat-number">${totalBookings}</div>
                <div class="stat-label">Reservas Totales</div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="actions-card">
        <h2 class="actions-title">
            <i class="bi bi-lightning-charge"></i>
            Acciones Rápidas
        </h2>

        <a href="${pageContext.request.contextPath}/admin/spaces/new" class="action-link">
            <div class="action-icon">
                <i class="bi bi-plus-circle"></i>
            </div>
            <div class="action-text">
                <div class="action-title">Crear Nuevo Espacio</div>
                <div class="action-description">Agregar canchas, salones y más</div>
            </div>
            <i class="bi bi-chevron-right"></i>
        </a>

        <a href="${pageContext.request.contextPath}/admin/bookings" class="action-link">
            <div class="action-icon">
                <i class="bi bi-calendar-event"></i>
            </div>
            <div class="action-text">
                <div class="action-title">Ver Todas las Reservas</div>
                <div class="action-description">Gestionar y monitorear reservas</div>
            </div>
            <i class="bi bi-chevron-right"></i>
        </a>

        <a href="${pageContext.request.contextPath}/admin/users" class="action-link">
            <div class="action-icon">
                <i class="bi bi-person-gear"></i>
            </div>
            <div class="action-text">
                <div class="action-title">Administrar Usuarios</div>
                <div class="action-description">Gestionar residentes y permisos</div>
            </div>
            <i class="bi bi-chevron-right"></i>
        </a>

        <a href="${pageContext.request.contextPath}/admin/calendar" class="action-link">
            <div class="action-icon">
                <i class="bi bi-calendar3"></i>
            </div>
            <div class="action-text">
                <div class="action-title">Ver Calendario General</div>
                <div class="action-description">Vista completa de todas las reservas</div>
            </div>
            <i class="bi bi-chevron-right"></i>
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
