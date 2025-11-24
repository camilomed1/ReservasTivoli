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
    <title>Gestión de Reservas - Tivoli Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">


    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">

</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">
            <i class="bi bi-shield-lock"></i> Tivoli Admin
        </a>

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
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/spaces">
                        <i class="bi bi-grid"></i> Espacios
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/bookings">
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

<!-- CONTENT -->
<div class="admin-container">
    <h2><i class="bi bi-calendar-event"></i> Gestión de Reservas</h2>

    <c:if test="${empty bookings}">
        <div class="empty-state">
            <i class="bi bi-inbox"></i>
            <p>No hay reservas registradas</p>
        </div>
    </c:if>

    <c:if test="${not empty bookings}">
        <div class="table-responsive mt-4">
            <table class="table table-modern">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Usuario</th>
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
                        <td>${booking.id}</td>

                        <td>
                            <strong>${booking.user.fullName}</strong><br>
                            <small class="text-muted">Apto: ${booking.user.apartment}</small>
                        </td>

                        <td><strong>${booking.space.name}</strong></td>

                        <td>${booking.bookingDate}</td>

                        <td>${booking.startTime} - ${booking.endTime}</td>

                        <td>
                            <c:choose>
                                <c:when test="${booking.status == 'CONFIRMED'}">
                                    <span class="badge-status badge-confirmed">Confirmada</span>
                                </c:when>
                                <c:when test="${booking.status == 'PENDING'}">
                                    <span class="badge-status badge-pending">Pendiente</span>
                                </c:when>
                                <c:when test="${booking.status == 'CANCELLED'}">
                                    <span class="badge-status badge-cancelled">Cancelada</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-status badge-default">Completada</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <c:if test="${booking.status != 'CANCELLED'}">
                                <form action="${pageContext.request.contextPath}/admin/bookings/${booking.id}/cancel"
                                      method="post" style="display:inline;">
                                    <button type="submit" class="btn-cancel btn-sm"
                                            onclick="return confirm('¿Cancelar esta reserva?')">
                                        Cancelar
                                    </button>
                                </form>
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
