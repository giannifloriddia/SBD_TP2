<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Criar Tutor - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>👤 Criar Novo Tutor</h1>
        <p class="subtitle">Registo de cliente (pessoa singular ou empresa)</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="tutor" method="post">
        <input type="hidden" name="action" value="create">

        <!-- Tipo de Cliente -->
        <div class="section">
            <h3>🏢 Tipo de Cliente</h3>
            <div class="form-group">
                <label for="empresa" style="display: flex; align-items: center; cursor: pointer;">
                    <input type="checkbox" id="empresa" name="empresa" style="width: auto; margin-right: 10px;">
                    <span>Este tutor é uma empresa</span>
                </label>
                <small style="color: var(--text-muted);">Marque se for registar uma empresa em vez de pessoa
                    singular</small>
            </div>

            <div class="form-group" id="capitalSocialGroup">
                <label for="capitalSocial">💰 Capital Social (€):</label>
                <input type="number" id="capitalSocial" name="capitalSocial" min="0" placeholder="Ex: 50000">
                <small style="color: var(--text-muted);">Campo obrigatório para empresas</small>
            </div>
        </div>

        <!-- Identificação -->
        <div class="section">
            <h3>📋 Identificação</h3>

            <div class="form-group">
                <label for="nif">🆔 NIF (9 dígitos): *</label>
                <input type="text" id="nif" name="nif" required maxlength="9" pattern="[0-9]{9}"
                       placeholder="123456789">
            </div>

            <div class="form-group">
                <label for="nomeCompleto">✍️ Nome Completo: *</label>
                <input type="text" id="nomeCompleto" name="nomeCompleto" required
                       placeholder="João Silva ou Empresa Lda">
            </div>
        </div>

        <!-- Morada -->
        <div class="section">
            <h3>🏠 Morada</h3>

            <div class="form-group">
                <label for="moradaCompleta">📍 Morada Completa: *</label>
                <input type="text" id="moradaCompleta" name="moradaCompleta" required
                       placeholder="Rua X, Nº Y, Andar Z">
            </div>

            <div class="form-group">
                <label for="distrito">🗺️ Distrito:</label>
                <input type="text" id="distrito" name="distrito" placeholder="Ex: Lisboa, Porto">
            </div>

            <div class="form-group">
                <label for="concelho">🏘️ Concelho:</label>
                <input type="text" id="concelho" name="concelho" placeholder="Ex: Sintra, Matosinhos">
            </div>

            <div class="form-group">
                <label for="freguesia">🏡 Freguesia:</label>
                <input type="text" id="freguesia" name="freguesia" placeholder="Ex: São Domingos de Rana">
            </div>
        </div>

        <!-- Preferências -->
        <div class="section">
            <h3>🌍 Preferências</h3>
            <div class="form-group">
                <label for="prefLinguCult">🗣️ Preferência Linguística/Cultural:</label>
                <input type="text" id="prefLinguCult" name="prefLinguCult"
                       placeholder="Opcional: Ex - Português, Inglês">
                <small style="color: var(--text-muted);">Campo opcional para preferências de comunicação</small>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Criar Tutor</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>

<script>
    (function () {
        const empresaCheckbox = document.getElementById('empresa');
        const capitalGroup = document.getElementById('capitalSocialGroup');
        const capitalInput = document.getElementById('capitalSocial');

        function toggleCapital() {
            const isEmpresa = empresaCheckbox.checked;
            capitalGroup.style.display = isEmpresa ? 'block' : 'none';
            capitalInput.required = isEmpresa;
            if (!isEmpresa) {
                capitalInput.value = '';
            }
        }

        empresaCheckbox.addEventListener('change', toggleCapital);
        toggleCapital(); // Executar ao carregar
    })();
</script>
</body>
</html>
