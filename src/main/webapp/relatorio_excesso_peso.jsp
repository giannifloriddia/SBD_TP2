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
    <title>Tutores com Animais em Excesso de Peso - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>⚖️ Tutores com Animais em Excesso de Peso</h1>
        <p class="subtitle">Requisito 4.6 - Lista ordenada por nome do tutor</p>
    </div>

    <% if (tutores != null && !tutores.isEmpty()) { %>

    <div class="info-box"
         style="background: #fee2e2; border-left: 4px solid #ef4444; margin-bottom: 20px; color: var(--primary)">
        ⚠️ <strong>Atenção:</strong> <%= tutores.size() %> tutor(es) com animais acima do peso ideal detectados
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th style="width: 60px;">#️⃣</th>
                <th>👤 Tutor</th>
                <th style="width: 200px;">🐾 Quantidade de Animais</th>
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

    <!-- Health Alert Section -->
    <div class="section" style="margin-top: 30px;">
        <h3>🏥 Alertas de Saúde</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 15px;">
            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); border-left: 4px solid #ef4444;">
                <div style="font-size: 2rem; margin-bottom: 10px;">⚠️</div>
                <div style="font-weight: 600; color: var(--text-main); margin-bottom: 5px;">Obesidade Animal</div>
                <div style="color: var(--text-muted); font-size: 0.85rem;">Pode levar a problemas cardíacos e
                    articulares
                </div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); border-left: 4px solid #f59e0b;">
                <div style="font-size: 2rem; margin-bottom: 10px;">🍖</div>
                <div style="font-weight: 600; color: var(--text-main); margin-bottom: 5px;">Dieta Inadequada</div>
                <div style="color: var(--text-muted); font-size: 0.85rem;">Alimentação excessiva ou pouco exercício
                </div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); border-left: 4px solid #3b82f6;">
                <div style="font-size: 2rem; margin-bottom: 10px;">🏃</div>
                <div style="font-weight: 600; color: var(--text-main); margin-bottom: 5px;">Falta de Exercício</div>
                <div style="color: var(--text-muted); font-size: 0.85rem;">Sedentarismo contribui para o ganho de peso
                </div>
            </div>
        </div>
    </div>

    <!-- Recommendations Section -->
    <div class="section" style="margin-top: 30px;">
        <h3>💡 Recomendações para Tutores</h3>
        <div class="info-box">
            <ul style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                <li><strong>Consultas nutricionais:</strong> Agendar consulta com especialista para plano alimentar</li>
                <li><strong>Controlo de porções:</strong> Seguir rigorosamente as quantidades recomendadas de ração</li>
                <li><strong>Exercício regular:</strong> Aumentar atividade física diária (passeios, brincadeiras)</li>
                <li><strong>Reduzir petiscos:</strong> Limitar extras e evitar comida humana</li>
                <li><strong>Monitorização:</strong> Pesar o animal regularmente e acompanhar evolução</li>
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
            Todos os animais estão com peso adequado para a raça! Os tutores estão a manter boa saúde dos seus animais.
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
