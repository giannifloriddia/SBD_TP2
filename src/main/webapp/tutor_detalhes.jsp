<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Tutor" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Tutor tutor = (Tutor) request.getAttribute("tutor");
    if (tutor == null) {
        response.sendRedirect("tutor?action=list");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Detalhes do Tutor - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>👤 Detalhes do Tutor</h1>
        <p class="subtitle">Informação completa do responsável</p>
    </div>

    <!-- Header Info Card -->
    <div class="info-box" style="background: #dbeafe; border-left: 4px solid #3b82f6; margin-bottom: 25px;">
        <div style="display: flex; align-items: center; gap: 15px;">
            <div style="font-size: 3rem;">👤</div>
            <div>
                <div style="font-size: 1.3rem; font-weight: 700; color: #1e3a8a; margin-bottom: 5px;">
                    <%= tutor.getNomeCompleto() %>
                </div>
                <div style="color: #60a5fa;">
                    <strong>NIF:</strong> <%= tutor.getNif() %>
                    <% if (tutor.isEmpresa()) { %>
                    <span style="background: #f59e0b; color: white; padding: 2px 8px; border-radius: var(--radius-sm); margin-left: 10px; font-size: 0.75rem; font-weight: 600;">
                        🏢 EMPRESA
                    </span>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <!-- Details Grid -->
    <div class="section">
        <h3>📋 Informações Pessoais</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">

            <div style="background: var(--bg-surface); padding: 15px; border-radius: var(--radius-md); border-left: 3px solid var(--primary);">
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">🆔 NIF</div>
                <div style="font-weight: 600; color: var(--text-main); font-family: monospace;"><%= tutor.getNif() %>
                </div>
            </div>

            <div style="background: var(--bg-surface); padding: 15px; border-radius: var(--radius-md); border-left: 3px solid var(--primary);">
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">👤 Nome Completo</div>
                <div style="font-weight: 600; color: var(--text-main);"><%= tutor.getNomeCompleto() %>
                </div>
            </div>

            <div style="background: var(--bg-surface); padding: 15px; border-radius: var(--radius-md); border-left: 3px solid var(--primary);">
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">🏢 Tipo</div>
                <div style="font-weight: 600; color: var(--text-main);">
                    <%= tutor.isEmpresa() ? "Empresa 🏢" : "Particular 👤" %>
                </div>
            </div>

            <% if (tutor.isEmpresa() && tutor.getCapitalSocial() != null) { %>
            <div style="background: var(--bg-surface); padding: 15px; border-radius: var(--radius-md); border-left: 3px solid #f59e0b;">
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">💰 Capital Social</div>
                <div style="font-weight: 600; color: var(--text-main);"><%= tutor.getCapitalSocial() %>€</div>
            </div>
            <% } %>

            <div style="background: var(--bg-surface); padding: 15px; border-radius: var(--radius-md); border-left: 3px solid var(--primary);">
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">🌍 Preferência Cultural
                </div>
                <div style="font-weight: 600; color: var(--text-main);">
                    <%= tutor.getPrefLinguCult() != null && !tutor.getPrefLinguCult().isEmpty() ? tutor.getPrefLinguCult() : "-" %>
                </div>
            </div>
        </div>
    </div>

    <!-- Address Section -->
    <div class="section">
        <h3>🏠 Morada</h3>
        <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); border-left: 4px solid #10b981;">
            <div style="font-weight: 600; color: var(--text-main); font-size: 1.1rem; margin-bottom: 15px;">
                <%= tutor.getMoradaCompleta() %>
            </div>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 15px; margin-top: 15px;">
                <div>
                    <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 3px;">🗺️ Distrito</div>
                    <div style="font-weight: 600; color: var(--text-main);">
                        <%= tutor.getDistrito() != null && !tutor.getDistrito().isEmpty() ? tutor.getDistrito() : "-" %>
                    </div>
                </div>
                <div>
                    <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 3px;">🏘️ Concelho</div>
                    <div style="font-weight: 600; color: var(--text-main);">
                        <%= tutor.getConcelho() != null && !tutor.getConcelho().isEmpty() ? tutor.getConcelho() : "-" %>
                    </div>
                </div>
                <div>
                    <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 3px;">📍 Freguesia</div>
                    <div style="font-weight: 600; color: var(--text-main);">
                        <%= tutor.getFreguesia() != null && !tutor.getFreguesia().isEmpty() ? tutor.getFreguesia() : "-" %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Action Buttons -->
    <div class="btn-group" style="margin-top: 30px;">
        <a href="editar_tutor.jsp?nif=<%= tutor.getNif() %>"
           class="btn-submit"
           style="text-decoration: none; display: inline-block;">
            ✏️ Editar Tutor
        </a>
        <a href="animal?action=byTutor&nif=<%= tutor.getNif() %>"
           style="background: var(--primary); color: white; padding: 10px 20px; border-radius: var(--radius-sm); text-decoration: none; font-weight: 600; display: inline-block;">
            🐾 Ver Animais
        </a>
        <button type="button" class="btn-back" onclick="history.back()">
            ← Voltar
        </button>
    </div>
</div>
</body>
</html>
