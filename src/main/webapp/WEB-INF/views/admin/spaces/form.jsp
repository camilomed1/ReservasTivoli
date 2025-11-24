<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 17/11/2025
  Time: 4:10 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Espacio - Tivoli Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">

</head>

<body>

<div class="container container-sp">
    <div class="card-modern">

        <h2 class="page-title">
            <i class="bi bi-plus-circle"></i> Crear Nuevo Espacio
        </h2>

        <form action="${pageContext.request.contextPath}/admin/spaces/save" method="post">

            <!-- Nombre -->
            <div class="mb-3">
                <label for="name">Nombre del Espacio <span class="text-danger">*</span></label>
                <input type="text" class="form-control" id="name" name="name"
                       placeholder="Ej: Cancha de Tenis" maxlength="100" required>
            </div>

            <!-- Descripción -->
            <div class="mb-3">
                <label for="description">Descripción</label>
                <textarea class="form-control" id="description" name="description" rows="3"
                          placeholder="Descripción del espacio"></textarea>
            </div>

            <!-- Tipo -->
            <div class="mb-3">
                <label for="type">Tipo de Espacio <span class="text-danger">*</span></label>
                <select class="form-select" id="type" name="type" required>
                    <option value="">-- Selecciona un tipo --</option>
                    <c:forEach items="${spaceTypes}" var="type">
                        <option value="${type}">${type.displayName}</option>
                    </c:forEach>
                </select>
            </div>

            <!-- Capacidad -->
            <div class="mb-3">
                <label for="capacity">Capacidad <span class="text-danger">*</span></label>
                <input type="number" class="form-control" id="capacity" name="capacity"
                       min="1" placeholder="Número de personas" required>
            </div>

            <!-- Imagen -->
            <div class="mb-3">
                <label for="imageUrl">URL de Imagen</label>
                <input type="url" class="form-control" id="imageUrl" name="imageUrl"
                       placeholder="https://ejemplo.com/imagen.jpg">
            </div>

            <!-- Reglas -->
            <div class="mb-3">
                <label for="rules">Reglas del Espacio</label>
                <textarea class="form-control" id="rules" name="rules" rows="3"
                          placeholder="Reglas y normas de uso"></textarea>
            </div>

            <!-- Disponible -->
            <div class="form-check mb-4">
                <input type="checkbox" class="form-check-input" id="available" name="available" checked>
                <label class="form-check-label" for="available">
                    Disponible para reservas
                </label>
            </div>

            <!-- Botones -->
            <div class="d-grid gap-3">
                <button type="submit" class="btn-primary-custom">
                    <i class="bi bi-save"></i> Guardar Espacio
                </button>

                <a href="${pageContext.request.contextPath}/admin/spaces" class="btn-secondary-custom text-center">
                    <i class="bi bi-x-circle"></i> Cancelar
                </a>
            </div>

        </form>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

