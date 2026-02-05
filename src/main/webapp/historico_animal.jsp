<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, java.util.List, model.Historico" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Historico> hist = (List<Historico>) request.getAttribute("historico");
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
        <h1>📝 Histórico Clínico</h1>
        <p class="subtitle">Registo completo de serviços veterinários</p>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-back" onclick="history.back()">← Voltar</button>
    </div>

    <% if (hist == null || hist.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 40px;">
        <div style="font-size: 4rem; margin-bottom: 15px;">📋</div>
        <p style="color: var(--text-main); font-size: 1.1rem; margin-bottom: 10px;">
            <strong>Nenhum serviço registado</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.9rem;">
            Ainda não existem consultas ou tratamentos registados para este animal.
        </p>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de registos:</strong> <%= hist.size() %> serviço(s) encontrado(s)
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>📅 Data/Hora</th>
                <th>📝 Descrição</th>
                <th>🐾 ID Animal</th>
                <th>📊 Estado</th>
                <th>💰 Custo</th>
                <th>⭐ Avaliação</th>
            </tr>
            </thead>
            <tbody>
            <% for (Historico historico : hist) { %>
            <tr>
                <td style="white-space: nowrap;">
                    <strong><%= historico.getDataHora() %>
                    </strong>
                </td>
                <td><%= historico.getDescricao() %>
                </td>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); font-weight: 600;">
                            <%= historico.getIdAnimal() %>
                        </span>
                </td>
                <td>
                    <% String estado = historico.getEstado();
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
                    <%= String.format("%.2f€", historico.getCusto()) %>
                </td>
                <td style="text-align: center;">
                    <% if (historico.getAvaliacao() == null && "Realizado".equals(historico.getEstado())) { %>
                    <a href="servico?action=avaliarForm&dataHora=<%= historico.getDataHora() %>&idAnimal=<%= historico.getIdAnimal() %>"
                       class="btn-small"
                       style="background: var(--primary); color: white; padding: 6px 12px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.85rem; font-weight: 600;">
                        ⭐ Avaliar
                    </a>
                    <% } else if (historico.getAvaliacao() != null) { %>
                    <span style="background: var(--bg-input); padding: 6px 12px; border-radius: var(--radius-sm); font-size: 0.85rem;">
                            <%= historico.getAvaliacao() %>
                        </span>
                    <% } else { %>
                    <span style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">
                            ⏳ Aguardar Realização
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
        <h3>📊 Resumo</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
            <%
                int realizados = 0, agendados = 0, cancelados = 0;
                double custoTotal = 0;
                for (Historico h : hist) {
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
