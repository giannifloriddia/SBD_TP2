<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Veterinario, dao.VeterinarioDAO" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    int nlicenca = Integer.parseInt(request.getParameter("licenca"));
    VeterinarioDAO veterinarioDAO = new VeterinarioDAO();
    Veterinario vet = veterinarioDAO.getVeterinarioByLicenca(nlicenca);

    if (vet == null) {
        response.sendRedirect("veterinario?action=list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Veterinário - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🩺 Editar Veterinário</h1>
        <p class="subtitle">Atualizar dados profissionais de <strong><%= vet.getNome() %>
        </strong></p>
    </div>

    <div class="info-box" style="margin-bottom: 25px;">
        🆔 <strong>Número de Licença (CPV):</strong> <%= vet.getNlicenca() %>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="veterinario" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="nlicenca" value="<%= vet.getNlicenca() %>">

        <div class="section">
            <h3>📋 Dados Profissionais</h3>

            <div class="form-group">
                <label for="nome">👤 Nome Completo: *</label>
                <input type="text"
                       id="nome"
                       name="nome"
                       required
                       value="<%= vet.getNome() %>"
                       placeholder="Ex: Dr. João Silva">
                <small style="color: var(--text-muted);">Nome completo do médico veterinário</small>
            </div>

            <div style="background: var(--bg-input); padding: 15px; border-radius: var(--radius-md); margin-top: 15px;">
                <p style="color: var(--text-muted); font-size: 0.9rem; margin: 0;">
                    💡 <strong>Nota:</strong> O número de licença (cédula profissional) não pode ser alterado após o
                    registo.
                </p>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Guardar Alterações</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>
</body>
</html>
