<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Rececionista".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Rececionista</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🏥 Dashboard Rececionista</h1>
        <p class="subtitle">Bem-vindo, <strong><%= loggedUser.getUsername() %>
        </strong>!</p>
    </div>

    <!-- SECÇÃO 1: Gestão de Tutores -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>

            <h3><span class="section-icon">📋</span> Gestão de Tutores [Req 1.1]</h3>
        </div>
        <div class="menu">
            <a href="tutor?action=list">
                <span class="menu-icon">👤</span>
                <span class="menu-title">Listar/Editar Tutores</span>
                <span class="menu-desc">Ver e modificar tutores</span>
            </a>
            <a href="tutor?action=createForm">
                <span class="menu-icon">➕</span>
                <span class="menu-title">Criar Novo Tutor</span>
                <span class="menu-desc">Registar novo cliente</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 2: Gestão de Animais -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">🐾</span> Gestão de Animais [Req 1.1]</h3>
        </div>
        <div class="menu">
            <a href="animal?action=createForm">
                <span class="menu-icon">🐕</span>
                <span class="menu-title">Criar Animal</span>
                <span class="menu-desc">Registar novo animal</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 3: Gestão de Serviços -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>

            <h3><span class="section-icon">📅</span> Gestão de Serviços [Req 1.2]</h3>
        </div>
        <div class="menu">
            <a href="servico?action=agendarForm">
                <span class="menu-icon">📅</span>
                <span class="menu-title">Agendar Serviço</span>
                <span class="menu-desc">Nova marcação</span>
            </a>
            <a href="reagendar_servico.jsp">
                <span class="menu-icon">🔄</span>
                <span class="menu-title">Reagendar Serviço</span>
                <span class="menu-desc">Alterar data/hora</span>
            </a>
            <a href="cancelar_servico.jsp">
                <span class="menu-icon">🚫</span>
                <span class="menu-title">Cancelar Serviço</span>
                <span class="menu-desc">Eliminar marcação</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 4: Sistema -->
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

