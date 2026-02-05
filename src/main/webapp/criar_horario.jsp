<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Criar Horário - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>⏰ Definir Período de Funcionamento</h1>
        <p class="subtitle">Configurar horários de atendimento por clínica</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <div class="info-box" style="margin-bottom: 25px;">
        💡 <strong>Dica:</strong> Os horários definidos serão aplicados para agendamentos nesta clínica.
    </div>

    <form action="horario" method="post">
        <input type="hidden" name="action" value="create">

        <div class="section">
            <h3>🏥 Localização</h3>
            <div class="form-group">
                <label for="localidade">Clínica: *</label>
                <select id="localidade" name="localidade" required>
                    <option value="">-- Selecione a Localidade --</option>
                    <%
                        List<String> clinicas = (List<String>) request.getAttribute("listaClinicas");
                        if (clinicas != null) {
                            for (String c : clinicas) {
                    %>
                    <option value="<%= c %>"><%= c %>
                    </option>
                    <% }
                    }
                    %>
                </select>
            </div>
        </div>

        <div class="section">
            <h3>📅 Data de Vigência</h3>
            <div class="form-group">
                <label for="dataVigor">Data: *</label>
                <input type="date" id="dataVigor" name="dataVigor" required>
                <small style="color: var(--text-muted);">Data a partir da qual este horário será válido</small>
            </div>
        </div>

        <div class="section">
            <h3>🕐 Horário de Funcionamento</h3>
            <div class="form-group">
                <label for="horaInicio">⏰ Hora de Abertura: *</label>
                <input type="time" id="horaInicio" name="horaInicio" required placeholder="Ex: 09:00">
            </div>

            <div class="form-group">
                <label for="horaFim">🕐 Hora de Encerramento: *</label>
                <input type="time" id="horaFim" name="horaFim" required placeholder="Ex: 18:00">
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Gravar Horário</button>
            <button type="button" class="btn-cancel" onclick="window.location.href='dashboard_admin.jsp'">❌ Cancelar
            </button>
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

    // Definir data mínima como hoje
    document.addEventListener('DOMContentLoaded', function () {
        const dataInput = document.getElementById('dataVigor');
        const hoje = new Date().toISOString().split('T')[0];
        dataInput.min = hoje;
    });
</script>
</body>
</html>
