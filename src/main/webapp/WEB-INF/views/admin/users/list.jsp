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
    <title>Gestión de Usuarios - Tivoli Admin</title>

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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/users">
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

            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">
                <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
            </a>

        </div>
    </div>
</nav>

<!-- Page Content -->
<div class="page-container">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="page-title"><i class="bi bi-people"></i> Gestión de Usuarios</h2>

        <a href="${pageContext.request.contextPath}/admin/users/new" class="btn-primary-custom">
            <i class="bi bi-person-plus"></i> Nuevo Usuario
        </a>
    </div>

    <!-- Success Alerts -->
    <c:if test="${param.success != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle"></i> Usuario guardado exitosamente
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${param.deleted != null}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle"></i> Usuario eliminado exitosamente
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- No Users -->
    <c:if test="${empty users}">
        <div class="alert alert-info text-center p-4">
            <i class="bi bi-inbox" style="font-size: 2rem;"></i><br>
            No hay usuarios registrados.
        </div>
    </c:if>

    <!-- Users Table -->
    <c:if test="${not empty users}">
        <div class="table-responsive table-modern">
            <table class="table mb-0">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre Completo</th>
                    <th>Email</th>
                    <th>Teléfono</th>
                    <th>Apartamento</th>
                    <th>Rol</th>
                    <th>Estado</th>
                    <th style="width: 160px;">Acciones</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach items="${users}" var="user">

                    <tr>
                        <td>${user.id}</td>
                        <td class="fw-semibold">${user.fullName}</td>
                        <td>${user.email}</td>
                        <td>${user.phone}</td>
                        <td>${user.apartment}</td>

                        <td>
                            <c:choose>
                                <c:when test="${user.role.name == 'ADMIN'}">
                                    <span class="badge-role-admin">Admin</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-role-user">Residente</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <c:choose>
                                <c:when test="${user.active}">
                                    <span class="badge-status-active">Activo</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-status-inactive">Inactivo</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td class="text-center">

                            <a href="${pageContext.request.contextPath}/admin/users/edit/${user.id}"
                               class="btn-warning-custom me-1">
                                <i class="bi bi-pencil"></i>
                            </a>

                            <c:if test="${user.role.name != 'ADMIN'}">
                                <a href="${pageContext.request.contextPath}/admin/users/delete/${user.id}"
                                   class="btn-danger-custom"
                                   onclick="return confirm('¿Eliminar a ${user.fullName}?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </c:if>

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

