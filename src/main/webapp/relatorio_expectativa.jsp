<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<String> animais = (List<String>) request.getAttribute("animais");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Animais que Ultrapassaram Expectativa de Vida - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🎂 Animais que Ultrapassaram Expectativa de Vida</h1>
        <p class="subtitle">Requisito 4.5 - Lista ordenada por idade (maior para menor)</p>
    </div>

    <% if (animais != null && !animais.isEmpty()) { %>

    <div class="info-box"
         style="background: #fee2e2; border-left: 4px solid #ef4444; margin-bottom: 20px; color: var(--primary)">
        🎉 <strong>Conquista:</strong> <%= animais.size() %> animal(is) a viver além da expectativa de vida da raça!
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th style="width: 80px;">🏆 #</th>
                <th>📋 Informação do Animal</th>
            </tr>
            </thead>
            <tbody>
            <% int i = 1;
                for (String animal : animais) { %>
            <tr>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 6px 12px; border-radius: var(--radius-sm); font-weight: 700; color: var(--primary);">
                            <%= i++ %>
                        </span>
                </td>
                <td style="font-weight: 500; color: var(--text-main);">
                    <%= animal %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Success Stats -->
    <div class="section" style="margin-top: 30px;">
        <h3>📊 Estatísticas de Longevidade</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #a855f7;">
                <div style="font-size: 2rem; margin-bottom: 10px;">🎂</div>
                <div style="font-size: 1.8rem; font-weight: 700; color: var(--text-main);"><%= animais.size() %>
                </div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Animais Longevos</div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #10b981;">
                <div style="font-size: 2rem; margin-bottom: 10px;">💚</div>
                <div style="font-size: 1.2rem; font-weight: 700; color: var(--text-main);">Cuidados</div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Excecionais</div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); text-align: center; border-left: 4px solid #3b82f6;">
                <div style="font-size: 2rem; margin-bottom: 10px;">🏥</div>
                <div style="font-size: 1.2rem; font-weight: 700; color: var(--text-main);">Saúde</div>
                <div style="color: var(--text-muted); font-size: 0.9rem;">Monitorizada</div>
            </div>
        </div>
    </div>

    <!-- Info Section -->
    <div class="section" style="margin-top: 30px;">
        <h3>ℹ️ Sobre a Longevidade Animal</h3>
        <div class="info-box">
            <ul style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                <li><strong>Cuidados veterinários regulares:</strong> Check-ups e vacinações em dia</li>
                <li><strong>Alimentação adequada:</strong> Ração de qualidade e porções controladas</li>
                <li><strong>Exercício físico:</strong> Atividade regular adaptada à idade e raça</li>
                <li><strong>Ambiente saudável:</strong> Lar seguro e livre de stress</li>
                <li><strong>Amor e atenção:</strong> Vínculo forte com os tutores</li>
            </ul>
        </div>
    </div>

    <% } else { %>

    <div class="info-box"
         style="text-align: center; padding: 60px 20px; background: #fef3c7; border-left: 4px solid #f59e0b;">
        <div style="font-size: 5rem; margin-bottom: 20px;">📅</div>
        <p style="color: #92400e; font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Sem dados disponíveis</strong>
        </p>
        <p style="color: #b45309; font-size: 0.95rem;">
            Nenhum animal ultrapassou a expectativa de vida da sua raça no momento.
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
