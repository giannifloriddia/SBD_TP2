<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Tutor, dao.TutorDAO" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Buscar tutor para preencher form
    int nif = Integer.parseInt(request.getParameter("nif"));
    TutorDAO tutorDAO = new TutorDAO();
    Tutor tutor = tutorDAO.getTutorByNif(nif);

    if (tutor == null) {
        response.sendRedirect("tutor?action=list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Tutor - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>👤 Editar Tutor</h1>
        <p class="subtitle">Atualizar dados de <strong><%= tutor.getNomeCompleto() %>
        </strong></p>
    </div>

    <div class="info-box" style="margin-bottom: 25px;">
        🆔 <strong>NIF:</strong> <%= tutor.getNif() %>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="tutor" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="nif" value="<%= tutor.getNif() %>">

        <!-- Identificação -->
        <div class="section">
            <h3>📋 Identificação</h3>
            <div class="form-group">
                <label for="nomeCompleto">✍️ Nome Completo: *</label>
                <input type="text"
                       id="nomeCompleto"
                       name="nomeCompleto"
                       required
                       value="<%= tutor.getNomeCompleto() %>"
                       placeholder="Nome completo do tutor">
            </div>
        </div>

        <!-- Morada -->
        <div class="section">
            <h3>🏠 Morada</h3>

            <div class="form-group">
                <label for="moradaCompleta">📍 Morada Completa: *</label>
                <input type="text"
                       id="moradaCompleta"
                       name="moradaCompleta"
                       required
                       value="<%= tutor.getMoradaCompleta() %>"
                       placeholder="Rua, Número, Andar">
            </div>

            <div class="form-group">
                <label for="distrito">🗺️ Distrito:</label>
                <input type="text"
                       id="distrito"
                       name="distrito"
                       value="<%= tutor.getDistrito() != null ? tutor.getDistrito() : "" %>"
                       placeholder="Ex: Lisboa, Porto">
            </div>

            <div class="form-group">
                <label for="concelho">🏘️ Concelho:</label>
                <input type="text"
                       id="concelho"
                       name="concelho"
                       value="<%= tutor.getConcelho() != null ? tutor.getConcelho() : "" %>"
                       placeholder="Ex: Sintra, Matosinhos">
            </div>

            <div class="form-group">
                <label for="freguesia">🏡 Freguesia:</label>
                <input type="text"
                       id="freguesia"
                       name="freguesia"
                       value="<%= tutor.getFreguesia() != null ? tutor.getFreguesia() : "" %>"
                       placeholder="Ex: São Domingos de Rana">
            </div>
        </div>

        <!-- Preferências -->
        <div class="section">
            <h3>🌍 Preferências</h3>
            <div class="form-group">
                <label for="prefLinguCult">🗣️ Preferência Linguística/Cultural:</label>
                <input type="text"
                       id="prefLinguCult"
                       name="prefLinguCult"
                       value="<%= tutor.getPrefLinguCult() != null ? tutor.getPrefLinguCult() : "" %>"
                       placeholder="Ex: Português, Inglês">
                <small style="color: var(--text-muted);">Campo opcional para preferências de comunicação</small>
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
