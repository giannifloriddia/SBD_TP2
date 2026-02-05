<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Horario, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Horario> horarios = (List<Horario>) request.getAttribute("horarios");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Horários - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>⏰ Horários de Funcionamento das Clínicas</h1>
        <p class="subtitle">Requisito 4.2 - Gestão e configuração de horários</p>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-submit" onclick="window.location.href='horario?action=createForm'">
            ➕ Criar Novo Horário
        </button>
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_admin.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>

    <% if (errorMessage != null) { %>
    <div class="error" style="margin-bottom: 20px;">
        <strong>❌ Erro:</strong> <%= errorMessage %>
    </div>
    <% } %>

    <% if (horarios == null || horarios.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">⏰</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Nenhum horário configurado</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem; margin-bottom: 20px;">
            Configure os horários de funcionamento das clínicas para permitir agendamentos.
        </p>
        <button type="button"
                class="btn-submit"
                onclick="window.location.href='horario?action=createForm'"
                style="margin-top: 10px;">
            ➕ Criar Primeiro Horário
        </button>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de horários configurados:</strong> <%= horarios.size() %> período(s)
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>🏥 Clínica</th>
                <th>📅 Dia da Semana</th>
                <th>🕐 Hora Início</th>
                <th>🕐 Hora Fim</th>
            </tr>
            </thead>
            <tbody>
            <% for (Horario horario : horarios) { %>
            <tr>
                <td style="font-weight: 600; color: var(--primary);">
                    <%= horario.getLocalidadeClinica() %>
                </td>
                <td>
                    <strong><%= horario.getNomeDiaSemana() %>
                    </strong>
                    <% if (horario.getDataVigor() != null) { %>
                    <span style="color: var(--text-muted); font-size: 0.85rem; margin-left: 8px;">
                            (<%= horario.getDataVigor() %>)
                        </span>
                    <% } %>
                </td>
                <td style="text-align: center; font-weight: 600; font-family: monospace; color: var(--text-main);">
                    <%= horario.getHoraInicio() %>
                </td>
                <td style="text-align: center; font-weight: 600; font-family: monospace; color: var(--text-main);">
                    <%= horario.getHoraFim() %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Info adicional -->
    <div class="section" style="margin-top: 30px;">
        <h3>ℹ️ Sobre a Gestão de Horários</h3>
        <div class="info-box">
            <ul style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                <li>Os horários definem quando cada clínica está disponível para agendamentos</li>
                <li>Cada clínica pode ter horários diferentes para cada dia da semana</li>
                <li>A data de vigor indica quando o horário entra em funcionamento</li>
                <li>Certifique-se de configurar horários para todos os dias úteis</li>
            </ul>
        </div>
    </div>
    <% } %>
</div>

<style>
    .table-container {
        overflow-x: auto;
        border: 1px solid var(--border-color);
        border-radius: var(--radius-md);
    }
</style>
</body>
</html>
