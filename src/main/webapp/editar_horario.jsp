<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Horario" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
    Horario horario = (Horario) request.getAttribute("horario");
    if (horario == null) {
        response.sendRedirect("horario?action=list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Horário - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>⏰ Editar Horário</h1>
        <p class="subtitle">Atualizar período de funcionamento</p>
    </div>

    <div class="info-box" style="margin-bottom: 25px;">
        🏥 <strong>Clínica:</strong> <%= horario.getLocalidadeClinica() %> |
        📅 <strong>Dia:</strong> <%= horario.getNomeDiaSemana() %>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="horario" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="oldLocalidade" value="<%= horario.getLocalidadeClinica() %>">
        <input type="hidden" name="oldDia" value="<%= horario.getDiaSemana() %>">

        <div class="section">
            <h3>🕐 Horário de Funcionamento</h3>

            <div class="form-group">
                <label for="horaInicio">⏰ Hora de Abertura: *</label>
                <input type="time"
                       id="horaInicio"
                       name="horaInicio"
                       required
                       value="<%= horario.getHoraInicio() %>">
            </div>

            <div class="form-group">
                <label for="horaFim">🕐 Hora de Encerramento: *</label>
                <input type="time"
                       id="horaFim"
                       name="horaFim"
                       required
                       value="<%= horario.getHoraFim() %>">
            </div>

            <div style="background: var(--bg-input); padding: 15px; border-radius: var(--radius-md); margin-top: 15px;">
                <p style="color: var(--text-muted); font-size: 0.9rem; margin: 0;">
                    💡 <strong>Nota:</strong> Certifique-se que a hora de encerramento é posterior à hora de abertura.
                </p>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Guardar Alterações</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>

<script>
    // Validação de hora fim > hora início
    document.querySelector('form').addEventListener('submit', function (e) {
        const inicio = document.getElementById('horaInicio').value;
        const fim = document.getElementById('horaFim').value;

        if (inicio && fim && fim <= inicio) {
            e.preventDefault();
            alert('⚠️ A hora de encerramento deve ser posterior à hora de abertura!');
        }
    });
</script>
</body>
</html>
