<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Invalidar sessão
    session.invalidate();
    // Redirecionar para login
    response.sendRedirect("login.jsp");
%>
