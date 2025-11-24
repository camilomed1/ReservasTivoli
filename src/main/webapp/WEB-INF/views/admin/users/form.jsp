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
    <title>${user.id == null ? 'Nuevo Usuario' : 'Editar Usuario'}</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">

</head>

<body>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-7 col-md-9">

            <div class="form-card">

                <h2 class="card-title mb-3">
                    ${user.id == null ? ' Nuevo Usuario' : ' Editar Usuario'}
                </h2>

                <p class="text-muted mb-4">
                    Completa la información del usuario. Los campos marcados con <span class="text-danger">*</span> son obligatorios.
                </p>

                <!-- Mensaje de error -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle"></i> ${error}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/admin/users/save" method="post">
                    <input type="hidden" name="id" value="${user.id}">

                    <!-- Nombre -->
                    <div class="mb-3">
                        <label for="fullName">Nombre Completo <span class="text-danger">*</span></label>
                        <input type="text" class="form-control"
                               id="fullName" name="fullName"
                               value="${user.fullName}"
                               maxlength="100" required
                               placeholder="Ej: Carlos Rodríguez">
                    </div>

                    <!-- Email -->
                    <div class="mb-3">
                        <label for="email">Email <span class="text-danger">*</span></label>
                        <input type="email" class="form-control"
                               id="email" name="email"
                               value="${user.email}"
                               maxlength="100" required
                               placeholder="usuario@ejemplo.com">
                    </div>

                    <!-- Password -->
                    <div class="mb-3">
                        <label for="password">
                            Contraseña
                            <c:if test="${user.id == null}">
                                <span class="text-danger">*</span>
                            </c:if>
                            <c:if test="${user.id != null}">
                                <small class="text-muted">(dejar en blanco para no cambiar)</small>
                            </c:if>
                        </label>

                        <input type="password" class="form-control"
                               id="password" name="password"
                        ${user.id == null ? 'required' : ''}
                               placeholder="Contraseña segura">
                    </div>

                    <!-- Teléfono -->
                    <div class="mb-3">
                        <label for="phone">Teléfono</label>
                        <input type="tel" class="form-control"
                               id="phone" name="phone"
                               value="${user.phone}"
                               maxlength="20"
                               placeholder="+573001234567">
                    </div>

                    <!-- Apartamento -->
                    <div class="mb-3">
                        <label for="apartment">Apartamento <span class="text-danger">*</span></label>
                        <input type="text" class="form-control"
                               id="apartment" name="apartment"
                               value="${user.apartment}"
                               maxlength="20" required
                               placeholder="Ej: 101, 201-A, etc.">
                    </div>

                    <!-- Rol -->
                    <div class="mb-3">
                        <label for="roleId">Rol <span class="text-danger">*</span></label>
                        <select class="form-select" id="roleId" name="roleId" required>
                            <option value="">-- Selecciona un rol --</option>
                            <c:forEach items="${roles}" var="role">
                                <option value="${role.id}"
                                    ${user.role != null && user.role.id == role.id ? 'selected' : ''}>
                                        ${role.name == 'ADMIN' ? 'Administrador' : 'Residente'}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Activo -->
                    <div class="mb-4 form-check">
                        <input type="checkbox" class="form-check-input"
                               id="active" name="active"
                        ${user.active == null || user.active ? 'checked' : ''}>
                        <label class="form-check-label" for="active">
                            Usuario activo
                        </label>
                    </div>

                    <!-- Botones -->
                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary-custom">
                            <i class="bi bi-save"></i> Guardar Usuario
                        </button>

                        <a href="${pageContext.request.contextPath}/admin/users"
                           class="btn btn-outline-secondary btn-secondary-custom">
                            <i class="bi bi-x-circle"></i> Cancelar
                        </a>
                    </div>

                </form>

            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
