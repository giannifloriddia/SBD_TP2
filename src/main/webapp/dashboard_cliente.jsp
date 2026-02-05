<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%@ page import="dao.TutorDAO" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Cliente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    TutorDAO tutorDAO = new TutorDAO();
    int id = loggedUser.getId();
    int nif = tutorDAO.getNifByIdUtilizador(id);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Cliente/Tutor</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🏠 Dashboard Cliente/Tutor</h1>
        <p class="subtitle">Bem-vindo, <strong><%= loggedUser.getUsername() %>
        </strong>!</p>
    </div>

    <!-- SECÇÃO 1: Gestão de Consultas -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">📅</span> Minhas Consultas [Req 3.2]</h3>
        </div>
        <div class="menu">
            <a href="servico?action=agendarForm&nifTutor=<%=nif%>">
                <span class="menu-icon">📅</span>
                <span class="menu-title">Agendar Consulta</span>
                <span class="menu-desc">Marcar nova consulta</span>
            </a>
            <a href="servico?action=reagendarList&tutorNif=<%=nif%>">
                <span class="menu-icon">🔄</span>
                <span class="menu-title">Reagendar Consulta</span>
                <span class="menu-desc">Alterar data/hora</span>
            </a>
        </div>
    </div>

    <!-- SECÇÃO 2: Meus Animais -->
    <div class="dashboard-section">
        <div class="section-header">
            <br>
            <h3><span class="section-icon">🐾</span> Meus Animais</h3>
        </div>
        <div class="menu">
            <a href="animal?action=byTutor&nif=<%=nif%>">
                <span class="menu-icon">🐕</span>
                <span class="menu-title">Ver Meus Animais</span>
                <span class="menu-desc">Lista de animais registados</span>
            </a>
            <a href="historico?tutorNif=<%=nif%>">
                <span class="menu-icon">📋</span>
                <span class="menu-title">Histórico Clínico</span>
                <span class="menu-desc">Ver consultas anteriores</span>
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
