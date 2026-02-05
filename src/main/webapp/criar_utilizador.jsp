<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Criar Utilizador - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <script>
        function validatePassword() {
            let password = document.getElementById("password").value;
            let confirmPassword = document.getElementById("confirm_password").value;

            if (password !== confirmPassword) {
                alert("❌ As passwords não coincidem! Por favor, tente novamente.");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
<div class="login-container">
    <!-- Header -->
    <div style="text-align: center; margin-bottom: 25px;">
        <div style="font-size: 50px; margin-bottom: 10px;">👤</div>
        <h2 style="margin: 0; color: var(--text-main); font-size: 1.8rem;">Criar Nova Conta</h2>
        <p style="color: var(--text-muted); margin-top: 8px; font-size: 0.9rem;">Preencha os dados abaixo para criar o
            seu utilizador</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error" style="margin-bottom: 20px;">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="utilizador" method="post" onsubmit="return validatePassword()">
        <input type="hidden" name="action" value="create">

        <div class="form-group">
            <label for="nif">🆔 NIF (9 dígitos):</label>
            <input type="text"
                   id="nif"
                   name="nif"
                   required
                   maxlength="9"
                   pattern="[0-9]{9}"
                   placeholder="123456789">
            <small style="color: var(--text-muted); font-size: 0.85rem;">Número de Identificação Fiscal válido</small>
        </div>

        <div class="form-group">
            <label for="username">👤 Nome de Utilizador:</label>
            <input type="text"
                   id="username"
                   name="username"
                   required
                   maxlength="15"
                   placeholder="Digite um username único">
            <small style="color: var(--text-muted); font-size: 0.85rem;">Máximo 15 caracteres</small>
        </div>

        <div class="form-group">
            <label for="password">🔒 Password:</label>
            <input type="password"
                   id="password"
                   name="password"
                   required
                   minlength="6"
                   placeholder="Mínimo 6 caracteres">
        </div>

        <div class="form-group">
            <label for="confirm_password">✅ Confirmar Password:</label>
            <input type="password"
                   id="confirm_password"
                   name="confirm_password"
                   required
                   minlength="6"
                   placeholder="Digite novamente a password">
        </div>

        <div class="btn-group" style="margin-top: 25px;">
            <button type="submit" class="btn-submit" style="width: 100%; margin-bottom: 10px;">
                ✅ Criar Utilizador
            </button>
            <button type="button" class="btn-cancel" style="width: 100%;" onclick="window.location.href='login.jsp'">
                ❌ Cancelar
            </button>
        </div>
    </form>

    <!-- Link de volta ao Login -->
    <div style="text-align: center; margin-top: 25px; padding-top: 20px; border-top: 1px solid var(--border-color);">
        <p style="color: var(--text-muted); font-size: 0.9rem;">
            Já tem conta?
            <a href="login.jsp" style="color: var(--primary); font-weight: 600; text-decoration: underline;">
                Faça login aqui
            </a>
        </p>
    </div>
</div>
</body>
</html>
