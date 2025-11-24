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
    <title>${space.name} - Tivoli Reservas</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">
</head>

<body>

<div class="detail-container">
    <!-- Back Link -->
    <a href="${pageContext.request.contextPath}/user/spaces" class="back-link">
        <i class="bi bi-arrow-left"></i>
        Volver a espacios
    </a>

    <div class="detail-card">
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

        <!-- Content -->
        <div class="detail-content">

            <!-- Header -->
            <div class="space-header">
                <h1 class="space-title">${space.name}</h1>
                <div class="space-badges">
                    <span class="badge-custom badge-type">
                        <i class="bi bi-tag"></i>
                        ${space.type.displayName}
                    </span>
                    <span class="badge-custom badge-capacity">
                        <i class="bi bi-people"></i>
                        ${space.capacity} personas
                    </span>
                </div>
            </div>

            <!-- Description -->
            <div class="detail-section">
                <h2 class="section-title">
                    <i class="bi bi-text-paragraph"></i>
                    Descripción
                </h2>
                <p class="section-content">
                    ${space.description}
                </p>
            </div>

            <!-- Rules -->
            <c:if test="${not empty space.rules}">
                <div class="detail-section">
                    <h2 class="section-title">
                        <i class="bi bi-clipboard-check"></i>
                        Reglas y Normas
                    </h2>
                    <p class="section-content muted">
                            ${space.rules}
                    </p>
                </div>
            </c:if>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/user/spaces/${space.id}/book"
                   class="btn-book">
                    <i class="bi bi-calendar-plus"></i>
                    Reservar Este Espacio
                </a>
                <a href="${pageContext.request.contextPath}/user/spaces"
                   class="btn-back">
                    <i class="bi bi-arrow-left"></i>
                    Volver a Espacios
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
