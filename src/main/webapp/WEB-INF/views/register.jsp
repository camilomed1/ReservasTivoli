<%--
  Created by IntelliJ IDEA.
  User: CAMILO1
  Date: 18/11/2025
  Time: 1:59 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - Tivoli Reservas</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS - UN SOLO ARCHIVO -->
    <link href="${pageContext.request.contextPath}/css/main.css" rel="stylesheet">
</head>

<body class="auth-page">

<div class="auth-container">
    <!-- Back -->
    <div class="back-link" style="text-align: center; margin-bottom: 20px;">
        <a href="${pageContext.request.contextPath}/" style="color: var(--text-light); text-decoration: none; font-size: 0.9rem; display: inline-flex; align-items: center; gap: 6px;">
            <i class="bi bi-arrow-left"></i> Volver al inicio
        </a>
    </div>

    <div class="auth-card register-card">
        <!-- Header -->
        <div class="auth-header">
            <div class="auth-logo">
                <i class="bi bi-person-plus-fill"></i>
            </div>
            <h1 class="auth-title">Crear Cuenta</h1>
            <p class="auth-subtitle">Únete a Tivoli Reservas</p>
        </div>

        <!-- Error Alert -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <strong>Error:</strong> ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Info Box -->
        <div class="info-box">
            <i class="bi bi-info-circle-fill"></i>
            Complete todos los campos marcados con <span class="required">*</span>.
            Luego podrá iniciar sesión con Google usando este email.
        </div>

        <!-- Form -->
        <form id="registerForm" action="${pageContext.request.contextPath}/register" method="post">

            <!-- Nombre -->
            <div class="mb-3">
                <label for="fullName" class="form-label">
                    <i class="bi bi-person"></i>
                    Nombre Completo <span class="required">*</span>
                </label>
                <input type="text"
                       class="form-control"
                       id="fullName"
                       name="fullName"
                       placeholder="Ej: María González"
                       maxlength="100"
                       required>
            </div>

            <!-- Email -->
            <div class="mb-3">
                <label for="email" class="form-label">
                    <i class="bi bi-envelope"></i>
                    Email <span class="required">*</span>
                </label>
                <input type="email"
                       class="form-control"
                       id="email"
                       name="email"
                       placeholder="tu@email.com"
                       maxlength="100"
                       required>
                <div class="form-text">
                    <i class="bi bi-lightbulb"></i> Podrás usar este email para login con Google
                </div>
            </div>

            <!-- Contraseña -->
            <div class="mb-3">
                <label for="password" class="form-label">
                    <i class="bi bi-lock"></i>
                    Contraseña <span class="required">*</span>
                </label>
                <input type="password"
                       class="form-control"
                       id="password"
                       name="password"
                       placeholder="Mínimo 8 caracteres"
                       minlength="8"
                       required>
                <div class="password-strength" id="passwordStrength"></div>
                <div class="form-text">Debe tener al menos 8 caracteres</div>
            </div>

            <!-- Confirmar Contraseña -->
            <div class="mb-3">
                <label for="confirmPassword" class="form-label">
                    <i class="bi bi-lock-fill"></i>
                    Confirmar Contraseña <span class="required">*</span>
                </label>
                <input type="password"
                       class="form-control"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Repite tu contraseña"
                       required>

                <div id="passwordError" class="validation-message error" style="display:none;">
                    <i class="bi bi-x-circle-fill"></i>
                    Las contraseñas no coinciden
                </div>

                <div id="passwordMatch" class="validation-message success" style="display:none;">
                    <i class="bi bi-check-circle-fill"></i>
                    Las contraseñas coinciden
                </div>
            </div>

            <!-- Teléfono -->
            <div class="mb-3">
                <label for="phone" class="form-label">
                    <i class="bi bi-telephone"></i>
                    Teléfono
                </label>
                <input type="tel"
                       class="form-control"
                       id="phone"
                       name="phone"
                       placeholder="+573001234567"
                       maxlength="20">
                <div class="form-text">Opcional: para notificaciones</div>
            </div>

            <!-- Apartamento -->
            <div class="mb-3">
                <label for="apartment" class="form-label">
                    <i class="bi bi-building"></i>
                    Apartamento <span class="required">*</span>
                </label>
                <input type="text"
                       class="form-control"
                       id="apartment"
                       name="apartment"
                       placeholder="Ej: Torre B - 302"
                       maxlength="20"
                       required>
            </div>

            <!-- Submit Button -->
            <button type="submit" class="btn-success-custom w-100 mb-3">
                <i class="bi bi-check-circle"></i>
                Crear Cuenta
            </button>
        </form>

        <!-- Footer -->
        <div class="auth-footer">
            ¿Ya tienes cuenta?
            <a href="${pageContext.request.contextPath}/login">
                Inicia sesión aquí
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    const password = document.getElementById('password');
    const confirmPassword = document.getElementById('confirmPassword');
    const passwordError = document.getElementById('passwordError');
    const passwordMatch = document.getElementById('passwordMatch');
    const passwordStrength = document.getElementById('passwordStrength');
    const form = document.getElementById('registerForm');

    // Password strength indicator
    password.addEventListener('input', function() {
        const value = password.value;
        const length = value.length;

        if (length === 0) {
            passwordStrength.style.width = '0';
            passwordStrength.className = 'password-strength';
        } else if (length < 8) {
            passwordStrength.style.width = '33%';
            passwordStrength.className = 'password-strength weak';
        } else if (length < 12) {
            passwordStrength.style.width = '66%';
            passwordStrength.className = 'password-strength medium';
        } else {
            passwordStrength.style.width = '100%';
            passwordStrength.className = 'password-strength strong';
        }

        if (confirmPassword.value) {
            validatePasswords();
        }
    });

    // Validate password match
    function validatePasswords() {
        if (confirmPassword.value === '') {
            passwordError.style.display = 'none';
            passwordMatch.style.display = 'none';
            confirmPassword.classList.remove('is-invalid', 'is-valid');
            return;
        }

        if (password.value !== confirmPassword.value) {
            passwordError.style.display = 'flex';
            passwordMatch.style.display = 'none';
            confirmPassword.classList.add('is-invalid');
            confirmPassword.classList.remove('is-valid');
            confirmPassword.setCustomValidity('Las contraseñas no coinciden');
        } else {
            passwordError.style.display = 'none';
            passwordMatch.style.display = 'flex';
            confirmPassword.classList.remove('is-invalid');
            confirmPassword.classList.add('is-valid');
            confirmPassword.setCustomValidity('');
        }
    }

    confirmPassword.addEventListener('input', validatePasswords);

    // Form validation
    form.addEventListener('submit', function(e) {
        if (password.value !== confirmPassword.value) {
            e.preventDefault();
            passwordError.style.display = 'flex';
            confirmPassword.focus();
        }
    });
</script>

</body>
</html>
