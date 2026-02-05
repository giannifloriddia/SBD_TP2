<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Tutor, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Tutor> tutores = (List<Tutor>) request.getAttribute("tutores");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Lista de Tutores - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>👤 Lista de Tutores</h1>
        <p class="subtitle">Gestão de responsáveis pelos animais registados</p>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-submit" onclick="window.location.href='criar_tutor.jsp'">
            ➕ Criar Novo Tutor
        </button>
        <button type="button" class="btn-back" onclick="history.back()">
            ← Voltar
        </button>
    </div>

    <% if (tutores == null || tutores.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">👥</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Nenhum tutor encontrado</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem; margin-bottom: 20px;">
            Ainda não existem tutores registados no sistema. Registe o primeiro tutor para começar.
        </p>
        <button type="button"
                class="btn-submit"
                onclick="window.location.href='criar_tutor.jsp'"
                style="margin-top: 10px;">
            ➕ Registar Primeiro Tutor
        </button>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de tutores:</strong> <%= tutores.size() %> tutor(es) registado(s)
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>🆔 NIF</th>
                <th>👤 Nome Completo</th>
                <th>🗺️ Distrito</th>
                <th>🏘️ Concelho</th>
                <th>🏠 Morada</th>
                <th>⚙️ Ações</th>
            </tr>
            </thead>
            <tbody>
            <% for (Tutor tutor : tutores) { %>
            <tr>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); font-weight: 600; font-family: monospace;">
                            <%= tutor.getNif() %>
                        </span>
                </td>
                <td style="font-weight: 600; color: var(--primary);">
                    <%= tutor.getNomeCompleto() %>
                </td>
                <td>
                    <%= tutor.getDistrito() != null && !tutor.getDistrito().isEmpty() ? tutor.getDistrito() : "<span style='color: var(--text-muted);'>-</span>" %>
                </td>
                <td>
                    <%= tutor.getConcelho() != null && !tutor.getConcelho().isEmpty() ? tutor.getConcelho() : "<span style='color: var(--text-muted);'>-</span>" %>
                </td>
                <td style="max-width: 250px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;"
                    title="<%= tutor.getMoradaCompleta() %>">
                    <%= tutor.getMoradaCompleta() %>
                </td>
                <td class="actions" style="white-space: nowrap;">
                    <a href="tutor?action=view&nif=<%= tutor.getNif() %>"
                       style="background: #3b82f6; color: white; padding: 6px 12px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.85rem; margin-right: 5px;">
                        👁️ Ver
                    </a>
                    <a href="editar_tutor.jsp?nif=<%= tutor.getNif() %>"
                       style="background: #f59e0b; color: white; padding: 6px 12px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.85rem; margin-right: 5px;">
                        ✏️ Editar
                    </a>
                    <a href="animal?action=byTutor&nif=<%= tutor.getNif() %>"
                       style="background: var(--primary); color: white; padding: 6px 12px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.85rem;">
                        🐾 Animais
                    </a>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% } %>
</div>

<style>
    .table-container {
        overflow-x: auto;
        border: 1px solid var(--border-color);
        border-radius: var(--radius-md);
    }

    .actions a {
        display: inline-block;
        transition: all 0.2s ease;
    }

    .actions a:hover {
        transform: scale(1.05);
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
    }
</style>
</body>
</html>
