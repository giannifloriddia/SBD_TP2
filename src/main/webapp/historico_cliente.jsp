<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Historico, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Historico> historicos = (List<Historico>) request.getAttribute("historicos");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Histórico Clínico - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>📝 Histórico Clínico dos Meus Animais</h1>
        <p class="subtitle">Requisito 3.1 - Consultar histórico clínico completo</p>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_cliente.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>

    <% if (historicos == null || historicos.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">📭</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Nenhum serviço registado</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem;">
            Os seus animais ainda não têm consultas ou tratamentos registados no sistema.
        </p>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de serviços:</strong> <%= historicos.size() %> registo(s) encontrado(s) para os seus animais
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>📅 Data/Hora</th>
                <th>🐾 Animal (ID)</th>
                <th>📝 Descrição</th>
                <th>🏥 Clínica</th>
                <th>📊 Estado</th>
                <th>💰 Custo</th>
                <th>⭐ Avaliação</th>
            </tr>
            </thead>
            <tbody>
            <% for (Historico hist : historicos) { %>
            <tr>
                <td style="white-space: nowrap;">
                    <strong><%= hist.getDataHora() %>
                    </strong>
                </td>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); font-weight: 600;">
                            <%= hist.getIdAnimal() %>
                        </span>
                </td>
                <td><%= hist.getDescricao() %>
                </td>
                <td>
                        <span style="color: var(--primary); font-weight: 600;">
                            <%= hist.getLocalidadeClinica() %>
                        </span>
                </td>
                <td>
                    <% String estado = hist.getEstado();
                        String estadoClass = "";
                        String estadoEmoji = "";
                        if ("Realizado".equals(estado)) {
                            estadoClass = "status-realizado";
                            estadoEmoji = "✅";
                        } else if ("Cancelado".equals(estado)) {
                            estadoClass = "status-cancelado";
                            estadoEmoji = "❌";
                        } else if ("Agendado".equals(estado)) {
                            estadoClass = "status-agendado";
                            estadoEmoji = "📅";
                        } else {
                            estadoClass = "status-outro";
                            estadoEmoji = "⏳";
                        }
                    %>
                    <span class="status-badge <%= estadoClass %>"
                          style="padding: 5px 12px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                            <%= estadoEmoji %> <%= estado %>
                        </span>
                </td>
                <td style="text-align: right; font-weight: 600; color: var(--primary);">
                    <%= String.format("%.2f€", hist.getCusto()) %>
                </td>
                <td style="text-align: center;">
                    <% if (hist.getAvaliacao() == null && "Realizado".equals(hist.getEstado())) { %>
                    <a href="servico?action=avaliarForm&idAnimal=<%= hist.getIdAnimal() %>&dataHora=<%= hist.getDataHora() %>"
                       class="btn-small"
                       style="background: var(--primary); color: white; padding: 6px 12px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.85rem; font-weight: 600;">
                        ⭐ Avaliar
                    </a>
                    <% } else if (hist.getAvaliacao() != null) { %>
                    <span style="background: #fef3c7; color: #92400e; padding: 6px 12px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                            ⭐ <%= hist.getAvaliacao() %>
                        </span>
                    <% } else { %>
                    <span style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">
                            - Sem avaliação -
                        </span>
                    <% } %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Resumo estatístico -->
    <div class="section" style="margin-top: 30px;">
        <h3>📊 Resumo Geral</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
            <%
                int realizados = 0, agendados = 0, cancelados = 0;
                double custoTotal = 0;
                for (Historico h : historicos) {
                    if ("Realizado".equals(h.getEstado())) realizados++;
                    else if ("Agendado".equals(h.getEstado())) agendados++;
                    else if ("Cancelado".equals(h.getEstado())) cancelados++;
                    custoTotal += h.getCusto();
                }
            %>
            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #10b981;">
                <div style="font-size: 2rem; margin-bottom: 10px;">✅</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= realizados %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Realizados</div>
            </div>

            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #3b82f6;">
                <div style="font-size: 2rem; margin-bottom: 10px;">📅</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= agendados %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Agendados</div>
            </div>

            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #ef4444;">
                <div style="font-size: 2rem; margin-bottom: 10px;">❌</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= cancelados %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Cancelados</div>
            </div>

            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid var(--primary);">
                <div style="font-size: 2rem; margin-bottom: 10px;">💰</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--primary);"><%= String.format("%.2f€", custoTotal) %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Custo Total</div>
            </div>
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

    .status-realizado {
        background: #d1fae5;
        color: #065f46;
    }

    .status-cancelado {
        background: #fee2e2;
        color: #991b1b;
    }

    .status-agendado {
        background: #dbeafe;
        color: #1e40af;
    }

    .status-outro {
        background: var(--bg-input);
        color: var(--text-muted);
    }

    .stat-card {
        transition: transform 0.2s ease;
    }

    .stat-card:hover {
        transform: translateY(-2px);
    }

    .btn-small:hover {
        background: #0ea572 !important;
        transform: scale(1.05);
    }
</style>
</body>
</html>
