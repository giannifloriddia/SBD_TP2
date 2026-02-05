<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Criar Veterinário - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🩺 Criar Novo Veterinário</h1>
        <p class="subtitle">Registo de profissional veterinário no sistema</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <div class="info-box" style="margin-bottom: 25px;">
        💡 <strong>Informação:</strong> A cédula profissional (número de licença) é obrigatória e deve ser única no
        sistema.
    </div>

    <form action="veterinario" method="post">
        <input type="hidden" name="action" value="create">

        <div class="section">
            <h3>📋 Dados Profissionais</h3>

            <div class="form-group">
                <label for="nlicenca">🆔 Número de Licença (Cédula Profissional): *</label>
                <input type="number"
                       id="nlicenca"
                       name="nlicenca"
                       required
                       min="1"
                       placeholder="Ex: 12345">
                <small style="color: var(--text-muted);">Cédula profissional emitida pela Ordem dos Médicos
                    Veterinários</small>
            </div>

            <div class="form-group">
                <label for="nome">👤 Nome Completo: *</label>
                <input type="text"
                       id="nome"
                       name="nome"
                       required
                       placeholder="Ex: Dr. João Silva">
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Criar Veterinário</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>
</body>
</html>
