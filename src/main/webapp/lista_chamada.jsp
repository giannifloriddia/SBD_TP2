<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Servico, dao.VeterinarioDAO, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Veterinario".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Obter número de licença do veterinário
    VeterinarioDAO vetDao = new VeterinarioDAO();
    int nLicenca = vetDao.getVeterinarioLicencaByUserID(loggedUser.getId());
    if (nLicenca == -1) {
        nLicenca = loggedUser.getId();
    }

    List<Servico> servicos = (List<Servico>) request.getAttribute("servicos");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Lista de Chamada - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>📋 Lista de Chamada do Veterinário</h1>
        <p class="subtitle">Requisito 2.4 - Agendamentos sob sua supervisão hoje</p>
    </div>

    <div class="info-box" style="margin-bottom: 20px;">
        🩺 <strong>Veterinário:</strong> <%= loggedUser.getUsername() %>
        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); margin-left: 10px;">
            Licença CPV: <%= nLicenca %>
        </span>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_vet.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>

    <% if (servicos == null || servicos.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">📅</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Nenhum agendamento para hoje</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem;">
            Não existem consultas ou procedimentos agendados para si neste momento.
        </p>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de agendamentos hoje:</strong> <%= servicos.size() %> serviço(s)
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>📅 Data/Hora</th>
                <th>🐾 Animal (ID)</th>
                <th>📝 Descrição</th>
                <th>🏥 Clínica</th>
                <th>💰 Custo</th>
                <th>⚙️ Ações</th>
            </tr>
            </thead>
            <tbody>
            <% for (Servico servico : servicos) { %>
            <tr>
                <td style="white-space: nowrap;">
                    <strong><%= servico.getDataHora() %>
                    </strong>
                </td>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); font-weight: 600;">
                            <%= servico.getIdAnimal() %>
                        </span>
                </td>
                <td><%= servico.getDescricao() %>
                </td>
                <td>
                        <span style="color: var(--primary); font-weight: 600;">
                            <%= servico.getLocalidadeClinica() %>
                        </span>
                </td>
                <td style="text-align: right; font-weight: 600; color: var(--primary);">
                    <%= String.format("%.2f€", servico.getCusto()) %>
                </td>
                <td class="actions" style="white-space: nowrap;">
                    <% if ("Agendado".equals(servico.getEstado()) || "Re-agendado".equals(servico.getEstado())) { %>

                    <!-- Atender Paciente -->
                    <a href="registar_consulta.jsp?dataHora=<%= servico.getDataHora() %>&localidade=<%= servico.getLocalidadeClinica() %>&idAnimal=<%= servico.getIdAnimal() %>&descricao=<%= servico.getDescricao() %>&vet=<%= nLicenca %>"
                       style="background: #10b981; color: white; padding: 8px 15px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.85rem; font-weight: 600; margin-right: 5px; display: inline-block;">
                        🩺 Atender
                    </a>

                    <!-- Cancelar -->
                    <form action="servico" method="post" style="display: inline-block; margin: 0;">
                        <input type="hidden" name="action" value="cancelar">
                        <input type="hidden" name="dataHora" value="<%= servico.getDataHora() %>">
                        <input type="hidden" name="localidade" value="<%= servico.getLocalidadeClinica() %>">
                        <input type="hidden" name="idAnimal" value="<%= servico.getIdAnimal() %>">
                        <button type="submit"
                                style="background: #ef4444; color: white; padding: 8px 15px; border-radius: var(--radius-sm); border: none; font-size: 0.85rem; font-weight: 600; cursor: pointer;"
                                onclick="return confirm('⚠️ Tem certeza que deseja CANCELAR este agendamento?\n\nEsta ação não pode ser desfeita!')">
                            🚫 Cancelar
                        </button>
                    </form>

                    <% } else { %>

                    <!-- Status Badge -->
                    <% String estado = servico.getEstado();
                        String estadoClass = "";
                        String estadoEmoji = "";
                        if ("Realizado".equals(estado)) {
                            estadoClass = "status-realizado";
                            estadoEmoji = "✅";
                        } else if ("Cancelado".equals(estado)) {
                            estadoClass = "status-cancelado";
                            estadoEmoji = "❌";
                        } else {
                            estadoClass = "status-outro";
                            estadoEmoji = "⏳";
                        }
                    %>
                    <span class="status-badge <%= estadoClass %>"
                          style="padding: 8px 15px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                            <%= estadoEmoji %> <%= estado %>
                        </span>

                    <% } %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Resumo de Estados -->
    <div class="section" style="margin-top: 30px;">
        <h3>📊 Resumo de Estados</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
            <%
                int pendentes = 0, realizados = 0, cancelados = 0;
                for (Servico s : servicos) {
                    if ("Agendado".equals(s.getEstado()) || "Re-agendado".equals(s.getEstado())) pendentes++;
                    else if ("Realizado".equals(s.getEstado())) realizados++;
                    else if ("Cancelado".equals(s.getEstado())) cancelados++;
                }
            %>
            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #f59e0b;">
                <div style="font-size: 2rem; margin-bottom: 10px;">⏳</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= pendentes %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Pendentes</div>
            </div>

            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #10b981;">
                <div style="font-size: 2rem; margin-bottom: 10px;">✅</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= realizados %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Realizados</div>
            </div>

            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #ef4444;">
                <div style="font-size: 2rem; margin-bottom: 10px;">❌</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= cancelados %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Cancelados</div>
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

    .actions a,
    .actions button {
        transition: all 0.2s ease;
    }

    .actions a:hover,
    .actions button:hover {
        transform: scale(1.05);
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
    }
</style>
</body>
</html>
