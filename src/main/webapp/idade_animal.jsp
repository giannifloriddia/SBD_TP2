<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String idadeInfo = (String) request.getAttribute("idadeInfo");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Idade do Animal - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>📊 Relatório de Idade e Escalão Etário</h1>
        <p class="subtitle">Cálculo detalhado da idade do animal</p>
    </div>

    <% if (idadeInfo != null && !idadeInfo.isEmpty()) { %>
    <div class="section">
        <h3>📋 Informação Calculada</h3>
        <div style="background: var(--bg-surface); border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 25px; line-height: 1.8;">
            <div style="font-size: 1rem; color: var(--text-main);">
                <%= idadeInfo.replace("\n", "<br>") %>
            </div>
        </div>
    </div>

    <!-- Info adicional sobre escalões -->
    <div class="section">
        <h3>ℹ️ Sobre os Escalões Etários</h3>
        <div class="info-box">
            <p style="margin-bottom: 10px; color: var(--text-main);"><strong>Classificação por idade:</strong></p>
            <ul style="margin: 10px 0 0 20px; color: var(--text-muted);">
                <li><strong>🐶 Filhote/Cachorro:</strong> 0 a 2 anos - Fase de crescimento e desenvolvimento</li>
                <li><strong>🐕 Adulto:</strong> 2 a 7 anos - Fase de maturidade e maior vitalidade</li>
                <li><strong>🦴 Sénior:</strong> 7+ anos - Requer cuidados especiais e check-ups frequentes</li>
            </ul>
        </div>
    </div>
    <% } else { %>
    <div class="info-box" style="text-align: center; padding: 40px;">
        <div style="font-size: 4rem; margin-bottom: 15px;">⚠️</div>
        <p style="color: var(--text-main); font-size: 1.1rem; margin-bottom: 10px;">
            <strong>Informação Indisponível</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.9rem;">
            Não foi possível calcular a idade do animal. Verifique se os dados de nascimento estão corretos.
        </p>
    </div>
    <% } %>

    <div class="btn-group" style="margin-top: 30px;">
        <button type="button" class="btn-back" onclick="history.back()">← Voltar</button>
    </div>
</div>
</body>
</html>
