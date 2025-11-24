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
    <title>Gestión de Espacios - Tivoli Admin</title>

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
        <a class="navbar-brand" href="#"><i class="bi bi-building"></i> Tivoli Admin</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                        <i class="bi bi-people"></i> Usuarios
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/spaces">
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

            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
        </div>
    </div>
</nav>

<!-- Page Content -->
<div class="page-container">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="page-title"><i class="bi bi-grid"></i> Gestión de Espacios</h2>

        <a href="${pageContext.request.contextPath}/admin/spaces/new" class="btn-primary-custom">
            <i class="bi bi-plus-circle"></i> Nuevo Espacio
        </a>
    </div>

    <!-- Empty -->
    <c:if test="${empty spaces}">
        <div class="alert alert-info text-center p-4">
            <i class="bi bi-inbox" style="font-size: 2rem;"></i><br>
            No hay espacios registrados.
        </div>
    </c:if>

    <!-- Table -->
    <c:if test="${not empty spaces}">
        <div class="table-responsive table-modern">
            <table class="table mb-0">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Tipo</th>
                    <th>Capacidad</th>
                    <th>Estado</th>
                    <th style="width: 160px;">Acciones</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${spaces}" var="space">
                    <tr>
                        <td>${space.id}</td>

                        <td class="fw-semibold">${space.name}</td>

                        <td>
                            <span class="badge-type">${space.type.displayName}</span>
                        </td>

                        <td>${space.capacity} personas</td>

                        <td>
                            <c:choose>
                                <c:when test="${space.available}">
                                    <span class="badge-success-custom">Disponible</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-danger-custom">No disponible</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td class="text-center">

                            <a href="${pageContext.request.contextPath}/admin/spaces/edit/${space.id}"
                               class="btn-warning-custom me-1">
                                <i class="bi bi-pencil"></i>
                            </a>

                            <a href="${pageContext.request.contextPath}/admin/spaces/delete/${space.id}"
                               class="btn-danger-custom"
                               onclick="return confirm('¿Eliminar ${space.name}?')">
                                <i class="bi bi-trash"></i>
                            </a>

                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

