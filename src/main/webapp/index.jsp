<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Redirecionar para login se não houver sessão
    if (session.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    } else {
        // Se já tem sessão, redirecionar para dashboard apropriado
        model.User user = (model.User) session.getAttribute("loggedUser");
        String tipoUser = user.getTipoUser();

        switch (tipoUser) {
            case "Veterinario":
                response.sendRedirect("dashboard_vet.jsp");
                break;
            case "Rececionista":
                response.sendRedirect("dashboard_rececao.jsp");
                break;
            case "Gerente":
                response.sendRedirect("dashboard_admin.jsp");
                break;
            default:
                response.sendRedirect("dashboard_cliente.jsp");
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>VetCare - Sistema de Gestão Veterinária</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

</head>
<body>
<div class="welcome-box">
    <h1>🐾 VetCare</h1>
    <p class="subtitle">Sistema de Gestão Veterinária</p>
    <a href="login.jsp" class="btn">Entrar no Sistema</a>
</div>
</body>
</html>

