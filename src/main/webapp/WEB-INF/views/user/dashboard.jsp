<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 16/11/2025
  Time: 9:11 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi Dashboard - Tivoli Reservas</title>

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
        <a class="navbar-brand" href="${pageContext.request.contextPath}/user/dashboard">
            <i class="bi bi-building"></i>
            Tivoli Reservas
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/user/dashboard">
                        <i class="bi bi-house-door"></i> Inicio
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/spaces">
                        <i class="bi bi-grid"></i> Espacios
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/bookings">
                        <i class="bi bi-calendar-check"></i> Mis Reservas
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/calendar">
                        <i class="bi bi-calendar-event"></i> Calendario
                    </a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-3">
                <span class="navbar-text">
                    <i class="bi bi-person-circle"></i> ${user.fullName} • ${user.apartment}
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

    <!-- Welcome Section -->
    <div class="welcome-section">
        <h1 class="welcome-title">Bienvenido, ${user.fullName}</h1>
        <p class="welcome-subtitle">
            <i class="bi bi-building"></i>
            Apartamento ${user.apartment}
        </p>
    </div>

    <!-- Main Content -->
    <div class="row g-4">

        <!-- Próximas Reservas -->
        <div class="col-lg-7">
            <div class="card-modern">
                <div class="card-header-modern">
                    <i class="bi bi-calendar-event"></i>
                    Mis Próximas Reservas
                </div>
                <div class="card-body-modern">

                    <c:if test="${empty upcomingBookings}">
                        <div class="empty-state">
                            <i class="bi bi-calendar-x"></i>
                            <p>No tienes reservas próximas</p>
                            <a href="${pageContext.request.contextPath}/user/spaces" class="btn btn-primary-custom" style="width: auto; padding: 12px 32px;">
                                <i class="bi bi-plus-circle"></i> Crear Reserva
                            </a>
                        </div>
                    </c:if>

                    <c:if test="${not empty upcomingBookings}">
                        <c:forEach items="${upcomingBookings}" var="booking">
                            <div class="booking-item">
                                <div class="d-flex justify-content-between align-items-start mb-2">
                                    <h3 class="booking-title">${booking.space.name}</h3>
                                    <span class="badge-status badge-${booking.status.name().toLowerCase()}">
                                        <i class="bi bi-check-circle-fill"></i>
                                        ${booking.status.displayName}
                                    </span>
                                </div>
                                <div class="booking-info">
                                    <div class="booking-detail">
                                        <i class="bi bi-calendar"></i>
                                        <span>${booking.bookingDate}</span>
                                    </div>
                                    <div class="booking-detail">
                                        <i class="bi bi-clock"></i>
                                        <span>${booking.startTime} - ${booking.endTime}</span>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>

                        <a href="${pageContext.request.contextPath}/user/bookings" class="btn btn-secondary-custom mt-3">
                            <i class="bi bi-list-ul"></i> Ver Todas Mis Reservas
                        </a>
                    </c:if>

                </div>
            </div>
        </div>

        <!-- Acciones Rápidas -->
        <div class="col-lg-5">
            <div class="card-modern">
                <div class="card-header-modern">
                    <i class="bi bi-lightning-charge"></i>
                    Acciones Rápidas
                </div>
                <div class="card-body-modern">
                    <div class="d-grid gap-3">
                        <a href="${pageContext.request.contextPath}/user/spaces" class="btn-action btn-primary-custom">
                            <i class="bi bi-grid"></i>
                            Ver Espacios Disponibles
                        </a>

                        <a href="${pageContext.request.contextPath}/user/bookings" class="btn-action btn-secondary-custom">
                            <i class="bi bi-calendar-check"></i>
                            Mis Reservas
                        </a>

                        <a href="${pageContext.request.contextPath}/user/calendar" class="btn-action btn-primary-custom">
                            <i class="bi bi-calendar-event"></i>
                            Ver Calendario
                        </a>
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

