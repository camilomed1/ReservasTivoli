<!-- Custom CSS - UN SOLO ARCHIVO -->
<link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet"><%--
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
    <title>Nueva Reserva - Tivoli Reservas</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">

</head>

<body>

<div class="booking-container">
    <!-- Back Link -->
    <a href="${pageContext.request.contextPath}/user/spaces/${space.id}" class="back-link">
        <i class="bi bi-arrow-left"></i>
        Volver al espacio
    </a>

    <div class="booking-card">
        <!-- Header -->
        <div class="card-header-custom">
            <h1 class="card-title">
                <i class="bi bi-calendar-plus"></i>
                Nueva Reserva
            </h1>
        </div>

        <!-- Body -->
        <div class="card-body-custom">

            <!-- Space Info -->
            <div class="space-info">
                <h2 class="space-info-title">
                    <i class="bi bi-building"></i>
                    ${space.name}
                </h2>
                <p class="space-info-details">
                    ${space.type.displayName} • Capacidad: ${space.capacity} personas
                </p>
            </div>

            <!-- Error Alert -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    <strong>Error:</strong> ${error}
                </div>
            </c:if>

            <!-- Form -->
            <form action="${pageContext.request.contextPath}/user/bookings/create" method="post">
                <input type="hidden" name="spaceId" value="${space.id}">

                <!-- Fecha -->
                <div class="mb-3">
                    <label for="date" class="form-label">
                        <i class="bi bi-calendar3"></i>
                        Fecha <span class="required">*</span>
                    </label>
                    <input type="date"
                           class="form-control"
                           id="date"
                           name="date"
                           required>
                    <div class="form-text">Selecciona el día de tu reserva</div>
                </div>

                <!-- Hora Inicio -->
                <div class="mb-3">
                    <label for="startTime" class="form-label">
                        <i class="bi bi-clock"></i>
                        Hora de Inicio <span class="required">*</span>
                    </label>
                    <select class="form-control" id="startTime" name="startTime" required>
                        <option value="">Selecciona hora</option>
                        <c:forEach var="h" begin="7" end="22">
                            <option value="${h < 10 ? '0' : ''}${h}:00">
                                    ${h < 10 ? '0' : ''}${h}:00
                            </option>
                            <c:if test="${h < 22}">
                                <option value="${h < 10 ? '0' : ''}${h}:30">
                                        ${h < 10 ? '0' : ''}${h}:30
                                </option>
                            </c:if>
                        </c:forEach>
                    </select>
                </div>

                <!-- Hora Fin -->
                <div class="mb-3">
                    <label for="endTime" class="form-label">
                        <i class="bi bi-clock-fill"></i>
                        Hora de Fin <span class="required">*</span>
                    </label>
                    <select class="form-control" id="endTime" name="endTime" required>
                        <option value="">Selecciona hora</option>
                        <c:forEach var="h" begin="7" end="22">
                            <option value="${h < 10 ? '0' : ''}${h}:00">
                                    ${h < 10 ? '0' : ''}${h}:00
                            </option>
                            <c:if test="${h < 22}">
                                <option value="${h < 10 ? '0' : ''}${h}:30">
                                        ${h < 10 ? '0' : ''}${h}:30
                                </option>
                            </c:if>
                        </c:forEach>
                    </select>
                    <div class="form-text">La hora de fin debe ser posterior a la de inicio</div>
                </div>

                <!-- Notas -->
                <div class="mb-4">
                    <label for="notes" class="form-label">
                        <i class="bi bi-journal-text"></i>
                        Notas (opcional)
                    </label>
                    <textarea class="form-control"
                              id="notes"
                              name="notes"
                              rows="3"
                              placeholder="Información adicional sobre tu reserva..."></textarea>
                </div>

                <!-- Buttons -->
                <div class="row g-3">
                    <div class="col-12">
                        <button type="submit" class="btn-submit">
                            <i class="bi bi-check-circle"></i>
                            Confirmar Reserva
                        </button>
                    </div>
                    <div class="col-12">
                        <a href="${pageContext.request.contextPath}/user/spaces/${space.id}"
                           class="btn-cancel-custom">
                            <i class="bi bi-x-circle"></i>
                            Cancelar
                        </a>
                    </div>
                </div>
            </form>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Establecer fecha mínima como hoy
    const dateInput = document.getElementById('date');
    const today = new Date().toISOString().split('T')[0];
    dateInput.min = today;

    // Validar que hora fin sea mayor que hora inicio
    const startTime = document.getElementById('startTime');
    const endTime = document.getElementById('endTime');

    function validateTimes() {
        if (startTime.value && endTime.value) {
            if (endTime.value <= startTime.value) {
                endTime.setCustomValidity('La hora de fin debe ser posterior a la hora de inicio');
            } else {
                endTime.setCustomValidity('');
            }
        }
    }
    function validateTimeField(input) {
        const value = input.value;
        if (!value) return;

        const [hour, minute] = value.split(":").map(Number);

        // Validar rango
        if (hour < 7 || hour > 22) {
            input.setCustomValidity("La hora debe estar entre 07:00 y 22:00.");
            return;
        }

        // Validar minutos correctos (:00 o :30)
        if (minute !== 0 && minute !== 30) {
            input.setCustomValidity("Solo se permiten horas en punto o y media.");
            return;
        }

        input.setCustomValidity(""); // válido
    }

    const start = document.getElementById("startTime");
    const end = document.getElementById("endTime");

    start.addEventListener("change", () => validateTimeField(start));
    end.addEventListener("change", () => validateTimeField(end));

    start.addEventListener("input", () => validateTimeField(start));
    end.addEventListener("input", () => validateTimeField(end));


    startTime.addEventListener('change', validateTimes);
    endTime.addEventListener('change', validateTimes);
</script>

</body>
</html>
