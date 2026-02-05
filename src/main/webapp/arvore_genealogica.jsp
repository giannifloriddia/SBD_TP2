<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String arvoreHtml = (String) request.getAttribute("arvoreHtml");
    String animalNome = (String) request.getAttribute("animalNome");
    String erro = (String) request.getAttribute("erro");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Árvore Genealógica - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🌳 Árvore Genealógica</h1>
        <% if (animalNome != null) { %>
        <p class="subtitle">Ascendência de <strong><%= animalNome %>
        </strong></p>
        <% } else { %>
        <p class="subtitle">Visualização da linhagem familiar</p>
        <% } %>
    </div>

    <% if (erro != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= erro %>
    </div>
    <% } else if (arvoreHtml != null) { %>

    <div class="info-box" style="margin-bottom: 20px;">
        💡 <strong>Dica:</strong> Deslize horizontalmente para explorar toda a árvore genealógica
    </div>

    <div class="tree-container"
         style="background: var(--bg-surface); border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; margin: 20px 0; overflow-x: auto; overflow-y: hidden;">
        <div class="tree-wrapper" style="min-width: max-content;">
            <%= arvoreHtml %>
        </div>
    </div>

    <p style="text-align: center; color: var(--text-muted); font-size: 0.9rem; margin-top: 15px;">
        👈 <strong>Deslize horizontalmente</strong> para ver toda a árvore 👉
    </p>

    <% } else { %>
    <div class="info-box" style="background: var(--bg-input); border-left: 3px solid var(--primary);">
        ℹ️ <strong>Informação:</strong> Dados genealógicos não disponíveis para este animal.
    </div>
    <% } %>

    <div class="section" style="margin-top: 30px;">
        <h3>⚡ Ações</h3>
        <div class="btn-group">
            <button type="button" class="btn-secondary" onclick="window.location.href='consultar_genealogia.jsp'">
                🔍 Nova Consulta
            </button>
            <button type="button" class="btn-back" onclick="window.location.href='dashboard_vet.jsp'">
                ← Voltar ao Dashboard
            </button>
        </div>
    </div>
</div>

<style>
    /* Estilos específicos para árvore genealógica */
    .tree-container {
        box-shadow: inset 0 2px 8px rgba(0, 0, 0, 0.1);
    }

    .tree-container::-webkit-scrollbar {
        height: 12px;
    }

    .tree-container::-webkit-scrollbar-track {
        background: var(--bg-surface-hover);
        border-radius: 6px;
    }

    .tree-container::-webkit-scrollbar-thumb {
        background: var(--primary);
        border-radius: 6px;
    }

    .tree-container::-webkit-scrollbar-thumb:hover {
        background: #0ea572;
    }
</style>
</body>
</html>
