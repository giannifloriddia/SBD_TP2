<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="util.ImportReport" %>
<%@ page import="util.ImportReport.ServicoImportStatus" %>
<%@ page import="util.ImportReport.CampoAlterado" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.User" %>
<%
    // Verificar login
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }// Obter report
    ImportReport report = (ImportReport) request.getAttribute("importReport");
    if (report == null) {
        out.println("<h2>❌ Erro: Relatório de importação não encontrado.</h2>");
        return;
    }
%>

<!DOCTYPE html><html>
<head>
    <meta charset="UTF-8">
    <title>Resultado da Importação - VetCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header"><h1>📋 Resultado da Importação</h1>
        <p class="subtitle">Requisito 4.4 - Relatório detalhado da importação de dados</p></div>
    <!-- RESUMO ESTATÍSTICO -->
    <div class="section">
        <h3>📊 Resumo Geral</h3>

        <div class="info-box" style="margin-bottom: 20px;">
            🐾 <strong>Animal:</strong> <%= report.getAnimalNome() %>
            <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); margin-left: 10px;">
            ID <%= report.getAnimalId() %>
        </span>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 25px;">
            <!-- Ficha Atualizada -->
            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid <%= report.isAnimalAtualizado() ? "#3b82f6" : "#94a3b8" %>;">
                <div style="font-size: 2rem; margin-bottom: 10px;"><%= report.isAnimalAtualizado() ? "✅" : "ℹ️" %>
                </div>
                <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-main);"><%= report.getCamposAlterados().size() %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Campos Alterados</div>
            </div>

            <!-- Serviços Novos -->
            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #10b981;">
                <div style="font-size: 2rem; margin-bottom: 10px;">✨</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: #10b981;"><%= report.getServicosNovos() %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Serviços Novos</div>
            </div>

            <!-- Duplicados -->
            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #f59e0b;">
                <div style="font-size: 2rem; margin-bottom: 10px;">⏭️</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: #f59e0b;"><%= report.getServicosDuplicados() %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Duplicados Ignorados</div>
            </div>

            <!-- Falhados -->
            <div class="stat-card"
                 style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #ef4444;">
                <div style="font-size: 2rem; margin-bottom: 10px;">❌</div>
                <div style="font-size: 1.5rem; font-weight: 700; color: #ef4444;"><%= report.getServicosFalhou() %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Serviços Falhados</div>
            </div>
        </div>
    </div>

    <!-- ALTERAÇÕES NO ANIMAL -->
    <% if (report.isAnimalAtualizado() && !report.getCamposAlterados().isEmpty()) { %>
    <div class="section">
        <h3>🔄 Alterações na Ficha do Animal</h3>
        <div style="background: var(--bg-surface); border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 20px;">
            <% for (Map.Entry<String, CampoAlterado> entry : report.getCamposAlterados().entrySet()) { %>
            <div style="padding: 12px; background: var(--bg-input); border-radius: var(--radius-sm); margin-bottom: 10px; display: flex; align-items: center; gap: 15px;">
                <div style="flex: 0 0 120px; font-weight: 600; color: var(--text-main);">
                    <%= entry.getKey() %>:
                </div>
                <div style="flex: 1; display: flex; align-items: center; gap: 10px;">
                <span style="padding: 6px 12px; background: #fee2e2; color: #991b1b; border-radius: var(--radius-sm); text-decoration: line-through;">
                    <%= entry.getValue().valorAntigo %>
                </span>
                    <span style="color: var(--primary); font-size: 1.2rem; font-weight: 700;">→</span>
                    <span style="padding: 6px 12px; background: #d1fae5; color: #065f46; border-radius: var(--radius-sm); font-weight: 600;">
                    <%= entry.getValue().valorNovo %>
                </span>
                </div>
            </div>
            <% } %>
        </div>
    </div>
    <% } %>

    <!-- DETALHES DOS SERVIÇOS -->
    <div class="section">
        <h3>🏥 Detalhes dos Serviços Importados</h3>

        <div class="table-container">
            <table>
                <thead>
                <tr>
                    <th>📅 Data/Hora</th>
                    <th>📝 Descrição</th>
                    <th>📊 Status</th>
                    <th>ℹ️ Motivo</th>
                    <th>💡 Solução</th>
                </tr>
                </thead>
                <tbody>
                <% for (ServicoImportStatus servico : report.getServicosStatus()) { %>
                <tr>
                    <td style="white-space: nowrap;"><strong><%= servico.dataHora %>
                    </strong></td>
                    <td><%= servico.descricao %>
                    </td>
                    <td>
                        <% if ("SUCCESS".equals(servico.status)) { %>
                        <span class="status-badge"
                              style="background: #d1fae5; color: #065f46; padding: 6px 12px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                            ✅ Importado
                        </span>
                        <% } else if ("DUPLICATE".equals(servico.status)) { %>
                        <span class="status-badge"
                              style="background: #fef3c7; color: #92400e; padding: 6px 12px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                            ⏭️ Duplicado
                        </span>
                        <% } else if ("FAILED".equals(servico.status)) { %>
                        <span class="status-badge"
                              style="background: #fee2e2; color: #991b1b; padding: 6px 12px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                            ❌ Falhou
                        </span>
                        <% } %>
                    </td>
                    <td style="color: var(--text-muted);"><%= servico.motivo %>
                    </td>
                    <td>
                        <% if (servico.solucao != null && !servico.solucao.isEmpty()) { %>
                        <span style="color: var(--primary); font-weight: 500;"><%= servico.solucao %></span>
                        <% } else { %>
                        <span style="color: var(--text-muted);">-</span>
                        <% } %>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <div class="btn-group" style="margin-top: 30px;">
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_admin.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>
</div>
<style> .table-container {
    overflow-x: auto;
    border: 1px solid var(--border-color);
    border-radius: var(--radius-md);
}

.stat-card {
    transition: transform 0.2s ease;
}

.stat-card:hover {
    transform: translateY(-2px);
} </style>
</body>
</html>