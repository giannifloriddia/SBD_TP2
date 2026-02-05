<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Gerente</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>👔 Dashboard Gerente</h1>
        <p class="subtitle">Bem-vindo, <strong><%= loggedUser.getUsername() %>
        </strong>!</p>
    </div>

    <!-- SECÇÃO 1: Gestão de Entidades -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">📊</span> Gestão de Entidades [Req 4.1]</h3>
        </div>
        <div class="menu">
            <a href="veterinario?action=list">
                <span class="menu-icon">🩺</span>
                <span class="menu-title">Gerir Veterinários</span>
                <span class="menu-desc">Ver, criar e editar veterinários</span>
            </a>
            <a href="tutor?action=list">
                <span class="menu-icon">👤</span>
                <span class="menu-title">Gerir Tutores</span>
                <span class="menu-desc">Ver, criar e editar tutores</span>
            </a>
            <a href="animal?action=list">
                <span class="menu-icon">🐾</span>
                <span class="menu-title">Gerir Animais</span>
                <span class="menu-desc">Ver, criar e editar animais</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 2: Gestão de Horários -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">⏰</span> Gestão de Horários [Req 4.2]</h3>
        </div>
        <div class="menu">
            <a href="horario?action=list">
                <span class="menu-icon">📋</span>
                <span class="menu-title">Ver Horários</span>
                <span class="menu-desc">Listar horários de trabalho</span>
            </a>
            <a href="horario?action=createForm">
                <span class="menu-icon">➕</span>
                <span class="menu-title">Criar Horário</span>
                <span class="menu-desc">Novo horário veterinário</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 3: Export/Import -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">💾</span> Export/Import [Req 4.3, 4.4]</h3>
        </div>
        <div class="menu">
            <a href="exportar_historico.jsp">
                <span class="menu-icon">⬇️</span>
                <span class="menu-title">Exportar Histórico</span>
                <span class="menu-desc">Exportar XML ou JSON</span>
            </a>
            <a href="importar_historico.jsp">
                <span class="menu-icon">⬆️</span>
                <span class="menu-title">Importar Histórico</span>
                <span class="menu-desc">Importar XML ou JSON</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 4: Relatórios -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">📈</span> Relatórios [Req 4.5-4.8]</h3>
        </div>
        <div class="menu">
            <a href="relatorio?action=animaisExpectativa">
                <span class="menu-icon">📈</span>
                <span class="menu-title">Expectativa de Vida</span>
                <span class="menu-desc">Animais acima expectativa [4.5]</span>
            </a>
            <a href="relatorio?action=tutoresExcessoPeso">
                <span class="menu-icon">⚖️</span>
                <span class="menu-title">Animais Excesso Peso</span>
                <span class="menu-desc">Top tutores com animais pesados [4.6]</span>
            </a>
            <a href="relatorio?action=tutoresCancelamentos">
                <span class="menu-icon">❌</span>
                <span class="menu-title">Cancelamentos</span>
                <span class="menu-desc">Tutores com mais cancelamentos [4.7]</span>
            </a>
            <a href="relatorio?action=agendamentosProxSemana">
                <span class="menu-icon">📅</span>
                <span class="menu-title">Próxima Semana</span>
                <span class="menu-desc">Agendamentos futuros [4.8]</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 5: Sistema -->
    <div class="dashboard-section">
        <div class="menu" style="grid-template-columns: 1fr;">
            <a href="logout.jsp" class="btn-danger-outline">
                <span class="menu-icon">🚪</span>
                <span class="menu-title">Terminar Sessão</span>
            </a>
        </div>
    </div>
</div>
</body>
</html>
