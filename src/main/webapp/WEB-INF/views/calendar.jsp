<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 22/11/2025
  Time: 4:19 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calendario - Tivoli Reservas</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.10/index.global.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <i class="bi bi-building"></i> Tivoli Reservas
        </a>
        <div class="d-flex gap-2 flex-wrap">
            <c:if test="${isAdmin}">
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-light btn-sm btn-nav">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
            </c:if>
            <c:if test="${!isAdmin}">
                <a href="${pageContext.request.contextPath}/user/dashboard" class="btn btn-light btn-sm btn-nav">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a href="${pageContext.request.contextPath}/user/bookings/new" class="btn btn-success btn-sm btn-nav">
                    <i class="bi bi-plus-circle"></i> Nueva Reserva
                </a>
            </c:if>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm btn-nav">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
        </div>
    </div>
</nav>

<!-- Contenido -->
<div class="calendar-wrapper">
    <div class="calendar-card">
        <div class="calendar-header">
            <h2 class="calendar-title">
                <i class="bi bi-calendar-event"></i>
                <c:if test="${isAdmin}">Calendario General</c:if>
                <c:if test="${!isAdmin}">Mi Calendario</c:if>
            </h2>
            <button class="btn-today" id="todayBtn">
                <i class="bi bi-calendar-check me-2"></i>Hoy
            </button>
        </div>

        <!-- Calendario -->
        <div id="calendar"></div>

        <!-- Leyenda -->
        <div class="legend">
            <div class="legend-item">
                <div class="legend-color" style="background:#3498db;"></div>
                <span>Cancha deportiva</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#1abc9c;"></div>
                <span>Piscina</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#e74c3c;"></div>
                <span>Zona BBQ</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#9b59b6;"></div>
                <span>Salón social</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#f39c12;"></div>
                <span>Gimnasio</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#e67e22;"></div>
                <span>Parque infantil</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#16a085;"></div>
                <span>Coworking</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background:#2ecc71;"></div>
                <span>Otro</span>
            </div>
            <c:if test="${!isAdmin}">
                <div class="legend-item">
                    <div class="legend-color" style="background:#95a5a6;"></div>
                    <span>Reserva de otro residente</span>
                </div>
            </c:if>
        </div>
    </div>
</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.10/index.global.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.10/locales/es.global.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const calendarEl = document.getElementById('calendar');
        const isAdmin = '${isAdmin}' === 'true';

        const calendar = new FullCalendar.Calendar(calendarEl, {
            initialView: 'dayGridMonth',
            locale: 'es',
            height: 'auto',
            slotMinTime: "07:00:00",
            slotMaxTime: "22:00:00",

            headerToolbar: {
                left: 'prev,next',
                center: 'title',
                right: 'dayGridMonth,timeGridWeek,timeGridDay'
            },

            buttonText: {
                today: 'Hoy',
                month: 'Mes',
                week: 'Semana',
                day: 'Día'
            },

            editable: false,
            selectable: false,

            events: function(info, success, failure) {
                const url = isAdmin
                    ? '${pageContext.request.contextPath}/admin/api/bookings'
                    : '${pageContext.request.contextPath}/user/api/bookings';

                fetch(url)
                    .then(r => {
                        if (!r.ok) throw new Error('Error al cargar');
                        return r.json();
                    })
                    .then(success)
                    .catch(error => {
                        console.error('Error:', error);
                        failure(error);
                    });
            },

            eventClick: function(info) {
                info.jsEvent.preventDefault();

                const start = new Date(info.event.start);
                const end = new Date(info.event.end);

                const formatDate = (date) => date.toLocaleDateString('es-CO', {
                    year: 'numeric',
                    month: 'long',
                    day: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit'
                });

                let details = '📅 DETALLES DE LA RESERVA\n\n';
                details += '🏢 Espacio: ' + info.event.extendedProps.spaceName + '\n';
                details += '⏰ Inicio: ' + formatDate(start) + '\n';
                details += '⏱️ Fin: ' + formatDate(end) + '\n';

                if (isAdmin || info.event.extendedProps.editable) {
                    details += '\n👤 Usuario: ' + info.event.extendedProps.userName + '\n';
                    details += '🏠 Apartamento: ' + info.event.extendedProps.apartment;
                }

                alert(details);
            }
        });

        calendar.render();

        document.getElementById('todayBtn').addEventListener('click', () => calendar.today());
    });
</script>

</body>
</html>

