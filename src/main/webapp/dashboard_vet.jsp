<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%@ page import="dao.VeterinarioDAO" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Veterinario".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
    VeterinarioDAO vetDao = new VeterinarioDAO();
    int nLicenca = vetDao.getVeterinarioLicencaByUserID(loggedUser.getId());
    if (nLicenca == -1) {
        nLicenca = loggedUser.getId();
    }
%>

<!DOCTYPE html>
<html>
<head><title>Dashboard Veterinário</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header"><h1>🩺 Dashboard Veterinário</h1>
        <p class="subtitle">Bem-vindo, <strong><%= loggedUser.getUsername() %>
        </strong>!</p></div>
    <!-- SECÇÃO 1: Consulta de Dados -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">🔍</span> Consulta de Informações</h3>
        </div>
        <div class="menu">
            <a href="autocomplete_animais.jsp">
                <span class="menu-icon">🔍</span>
                <span class="menu-title">Pesquisar Animais</span>
                <span class="menu-desc">Autocomplete por tutor [Req 2.1]</span>
            </a>
            <a href="consultar_idade.jsp">
                <span class="menu-icon">📊</span>
                <span class="menu-title">Calcular Idade</span>
                <span class="menu-desc">Idade do animal [Req 2.2]</span>
            </a>
            <a href="consultar_genealogia.jsp">
                <span class="menu-icon">🌳</span>
                <span class="menu-title">Árvore Genealógica</span>
                <span class="menu-desc">Visualizar ascendência [Req 2.3]</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 2: Atendimento -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">🩺</span> Consultas & Atendimento</h3>
        </div>
        <div class="menu">
            <a href="servico?action=listVet&vet=<%= nLicenca %>">
                <span class="menu-icon">📋</span>
                <span class="menu-title">Lista de Chamada</span>
                <span class="menu-desc">Pacientes do dia [Req 2.4]</span>
            </a>
            <a href="servico?action=agendarForm">
                <span class="menu-icon">📅</span>
                <span class="menu-title">Agendar Serviço</span>
                <span class="menu-desc">Nova marcação [Req 2.6]</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 3: Sistema -->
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