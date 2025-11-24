<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 16/11/2025
  Time: 9:09 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso Denegado</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-container {
            text-align: center;
            max-width: 500px;
        }
    </style>
</head>
<body>
<div class="error-container">
    <div style="font-size: 100px;">⛔</div>
    <h1 class="display-5 fw-bold text-danger mb-3">Acceso Denegado</h1>
    <p class="lead text-muted">No tienes permisos para acceder a esta página.</p>

    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary btn-lg me-2">
            ← Volver al Inicio
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-secondary btn-lg">
            Cerrar Sesión
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
