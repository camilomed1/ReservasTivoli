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
    <title>Espacios Disponibles - Tivoli Reservas</title>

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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/user/spaces">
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

            <a href="${pageContext.request.contextPath}/logout" class="btn btn-logout btn-sm">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
        </div>
    </div>
</nav>

<!-- Content -->
<div class="spaces-container">

    <!-- Header -->
    <div class="page-header">
        <h1 class="page-title">
            <i class="bi bi-grid"></i>
            Espacios Disponibles
        </h1>
        <p class="page-subtitle">Explora y reserva los espacios comunes de tu conjunto</p>
    </div>

    <!-- Spaces Grid or Empty State -->
    <c:choose>
        <c:when test="${empty spaces}">
            <div class="empty-state">
                <div class="empty-icon">
                    <i class="bi bi-building-x"></i>
                </div>
                <h2 class="empty-title">No hay espacios disponibles</h2>
                <p class="empty-text">En este momento no hay espacios disponibles para reservar</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row g-4">
                <c:forEach items="${spaces}" var="space">
                    <div class="col-md-6 col-lg-4">
                        <div class="space-card">
                            <!-- Image -->
                            <c:choose>
                                <c:when test="${not empty space.imageUrl}">
                                    <img src="${space.imageUrl}" alt="${space.name}" class="space-image">
                                </c:when>
                                <c:otherwise>
                                    <div class="space-image-placeholder">
                                        <i class="bi bi-building"></i>
                                    </div>
                                </c:otherwise>
                            </c:choose>

                            <!-- Body -->
                            <div class="space-body">
                                <h3 class="space-title">${space.name}</h3>

                                <div class="space-meta">
                                    <span class="badge-space">
                                        <i class="bi bi-tag"></i>
                                        ${space.type.displayName}
                                    </span>
                                    <div class="space-capacity">
                                        <i class="bi bi-people"></i>
                                        Capacidad: ${space.capacity} personas
                                    </div>
                                </div>

                                <p class="space-description">
                                        ${space.description}
                                </p>
                            </div>

                            <!-- Footer -->
                            <div class="space-footer">
                                <a href="${pageContext.request.contextPath}/user/spaces/${space.id}"
                                   class="btn-view">
                                    <i class="bi bi-eye"></i>
                                    Ver Detalles
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
