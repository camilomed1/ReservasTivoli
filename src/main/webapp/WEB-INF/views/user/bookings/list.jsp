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
    <title>Mis Reservas - Tivoli Reservas</title>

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
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/dashboard">
                        <i class="bi bi-house-door"></i> Inicio
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/spaces">
                        <i class="bi bi-grid"></i> Espacios
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/user/bookings">
                        <i class="bi bi-calendar-check"></i> Mis Reservas
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/user/calendar">
                        <i class="bi bi-calendar-event"></i> Calendario
                    </a>
                </li>
            </ul>

            <a href="${pageContext.request.contextPath}/logout" class="btn btn-logout btn-sm">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
        </div>
    </div>
</nav>

<!-- Content -->
<div class="content-container">

    <!-- Header -->
    <div class="page-header">
        <h1 class="page-title">
            <i class="bi bi-calendar-check"></i>
            Mis Reservas
        </h1>
        <p class="page-subtitle">Administra todas tus reservas de espacios comunes</p>
    </div>

    <!-- Success Alert -->
    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill"></i>
            <strong>¡Éxito!</strong> Reserva creada correctamente
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${param.cancelled != null}">
        <div class="alert alert-info alert-dismissible fade show" role="alert">
            <i class="bi bi-info-circle-fill"></i>
            <strong>Reserva cancelada</strong> exitosamente
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Table or Empty State -->
    <c:choose>
        <c:when test="${empty bookings}">
            <div class="table-card">
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="bi bi-calendar-x"></i>
                    </div>
                    <h3 class="empty-title">No tienes reservas</h3>
                    <p class="empty-text">
                        Aún no has realizado ninguna reserva.<br>
                        Explora nuestros espacios disponibles y reserva el que necesites.
                    </p>
                    <a href="${pageContext.request.contextPath}/user/spaces" class="btn-primary-custom">
                        <i class="bi bi-grid me-2"></i>Ver Espacios Disponibles
                    </a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-card">
                <div class="table-responsive">
                    <table class="table">
                        <thead>
                        <tr>
                            <th>Espacio</th>
                            <th>Fecha</th>
                            <th>Horario</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${bookings}" var="booking">
                            <tr>
                                <td>
                                    <div class="space-name">${booking.space.name}</div>
                                    <div class="space-type">${booking.space.type.displayName}</div>
                                </td>
                                <td>
                                    <i class="bi bi-calendar3 me-2 text-muted"></i>
                                        ${booking.bookingDate}
                                </td>
                                <td>
                                    <i class="bi bi-clock me-2 text-muted"></i>
                                        ${booking.startTime} - ${booking.endTime}
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${booking.status == 'CONFIRMED'}">
                                                <span class="badge-custom badge-success">
                                                    <i class="bi bi-check-circle"></i> Confirmada
                                                </span>
                                        </c:when>
                                        <c:when test="${booking.status == 'PENDING'}">
                                                <span class="badge-custom badge-warning">
                                                    <i class="bi bi-clock-history"></i> Pendiente
                                                </span>
                                        </c:when>
                                        <c:when test="${booking.status == 'CANCELLED'}">
                                                <span class="badge-custom badge-danger">
                                                    <i class="bi bi-x-circle"></i> Cancelada
                                                </span>
                                        </c:when>
                                        <c:otherwise>
                                                <span class="badge-custom badge-secondary">
                                                    <i class="bi bi-check2"></i> Completada
                                                </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:if test="${booking.status != 'CANCELLED' && booking.status != 'COMPLETED'}">
                                        <form action="${pageContext.request.contextPath}/user/bookings/${booking.id}/cancel"
                                              method="post"
                                              style="display:inline;"
                                              onsubmit="return confirm('¿Estás seguro de cancelar esta reserva?');">
                                            <button type="submit" class="btn-cancel">
                                                <i class="bi bi-x-circle me-1"></i> Cancelar
                                            </button>
                                        </form>
                                    </c:if>
                                    <c:if test="${booking.status == 'CANCELLED' || booking.status == 'COMPLETED'}">
                                        <span class="text-muted">—</span>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
