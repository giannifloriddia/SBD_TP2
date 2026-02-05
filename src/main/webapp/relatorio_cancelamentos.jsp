<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<String> tutores = (List<String>) request.getAttribute("tutores");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Tutores com Mais Cancelamentos - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🚫 Tutores com Mais Cancelamentos</h1>
        <p class="subtitle">Requisito 4.7 - Análise de cancelamentos do último trimestre (3 meses)</p>
    </div>

    <% if (tutores != null && !tutores.isEmpty()) { %>

    <div class="info-box"
         style="background: #fee2e2; border-left: 4px solid #ef4444; margin-bottom: 20px; color: var(--primary)">
        ⚠️ <strong>Alerta:</strong> <%= tutores.size() %> tutor(es) com cancelamentos recentes detectados
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th style="width: 60px;">#️⃣</th>
                <th>👤 Tutor</th>
                <th style="width: 150px;">🚫 Cancelamentos</th>
            </tr>
            </thead>
            <tbody>
            <% int i = 1;
                for (String tutor : tutores) { %>
            <tr>
                <td style="text-align: center; font-weight: 600; color: var(--text-muted);">
                    <%= i++ %>
                </td>
                <td colspan="2" style="font-weight: 600; color: var(--text-main);">
                    <%= tutor %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Recommendations Section -->
    <div class="section" style="margin-top: 30px;">
        <h3>💡 Recomendações</h3>
        <div class="info-box">
            <ul style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                <li>Contacte os tutores listados para perceber os motivos dos cancelamentos</li>
                <li>Verifique se existem problemas com horários ou disponibilidade de serviços</li>
                <li>Considere enviar lembretes automáticos antes das consultas</li>
                <li>Avalie a possibilidade de implementar política de cancelamento</li>
            </ul>
        </div>
    </div>

    <% } else { %>

    <div class="info-box"
         style="text-align: center; padding: 60px 20px; background: #d1fae5; border-left: 4px solid #10b981;">
        <div style="font-size: 5rem; margin-bottom: 20px;">✅</div>
        <p style="color: #065f46; font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Excelente!</strong>
        </p>
        <p style="color: #059669; font-size: 0.95rem;">
            Nenhum cancelamento registado nos últimos 3 meses. Os tutores estão a manter os seus compromissos!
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
