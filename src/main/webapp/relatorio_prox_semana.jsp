<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<String> agendamentos = (List<String>) request.getAttribute("agendamentos");

    // Calculate total
    int total = 0;
    if (agendamentos != null) {
        for (String ag : agendamentos) {
            String[] partes = ag.split(": ");
            if (partes.length > 1) {
                try {
                    total += Integer.parseInt(partes[1].trim());
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Agendamentos Próxima Semana - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>📅 Agendamentos Previstos para Próxima Semana</h1>
        <p class="subtitle">Requisito 4.8 - Quantidade de serviços agendados por tipo</p>
    </div>

    <% if (agendamentos != null && !agendamentos.isEmpty()) { %>

    <div class="info-box"
         style="background: #fee2e2; border-left: 4px solid #ef4444; margin-bottom: 20px; color: var(--primary)">
        📊 <strong>Período:</strong> Próximos 7 dias |
        <strong>Total de agendamentos:</strong> <%= total %> serviço(s)
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>📋 Tipo de Serviço</th>
                <th style="width: 150px; text-align: center;">📊 Quantidade</th>
            </tr>
            </thead>
            <tbody>
            <% for (String agendamento : agendamentos) {
                String[] partes = agendamento.split(": ");
                String tipo = partes[0];
                String qtd = partes.length > 1 ? partes[1] : "0";
            %>
            <tr>
                <td style="font-weight: 600; color: var(--text-main);">
                    <%= tipo %>
                </td>
                <td style="text-align: center;">
                        <span style="background: var(--primary); color: white; padding: 6px 2px; border-radius: var(--radius-sm); font-weight: 700; font-size: .8rem;">
                            <%= qtd %>
                        </span>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Weekly Summary Stats -->
    <div class="section" style="margin-top: 30px;">
        <h3>📊 Resumo Semanal</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #3b82f6;">
                <div style="font-size: 2rem; margin-bottom: 10px;">📅</div>
                <div style="font-size: 1.8rem; font-weight: 700; color: var(--text-main);"><%= total %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Total Agendamentos</div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #10b981;">
                <div style="font-size: 2rem; margin-bottom: 10px;">📋</div>
                <div style="font-size: 1.8rem; font-weight: 700; color: var(--text-main);"><%= agendamentos.size() %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Tipos de Serviços</div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #f59e0b;">
                <div style="font-size: 2rem; margin-bottom: 10px;">⏰</div>
                <div style="font-size: 1.8rem; font-weight: 700; color: var(--text-main);"><%= String.format("%.1f", total / 7.0) %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Média por Dia</div>
            </div>
        </div>
    </div>

    <!-- Planning Tips -->
    <div class="section" style="margin-top: 30px;">
        <h3>💡 Dicas de Planeamento</h3>
        <div class="info-box">
            <ul style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                <li><strong>Distribua a equipa:</strong> Aloque veterinários conforme demanda por tipo</li>
                <li><strong>Prepare materiais:</strong> Garanta stock de medicamentos e equipamentos</li>
                <li><strong>Contacte clientes:</strong> Envie lembretes 24h antes das consultas</li>
                <li><strong>Organize horários:</strong> Evite sobrecarga concentrando serviços similares</li>
            </ul>
        </div>
    </div>

    <% } else { %>

    <div class="info-box"
         style="text-align: center; padding: 60px 20px; background: #fef3c7; border-left: 4px solid #f59e0b;">
        <div style="font-size: 5rem; margin-bottom: 20px;">📭</div>
        <p style="color: #92400e; font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Sem agendamentos</strong>
        </p>
        <p style="color: #b45309; font-size: 0.95rem;">
            Não existem serviços agendados para a próxima semana.
        </p>
    </div>

    <% } %>

    <div class="btn-group" style="margin-top: 30px;">
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_admin.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>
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
