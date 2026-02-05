<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Veterinario, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Veterinario> veterinarios = (List<Veterinario>) request.getAttribute("veterinarios");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Lista de Veterinários - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🩺 Lista de Veterinários</h1>
        <p class="subtitle">Gestão de médicos veterinários do sistema</p>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-submit" onclick="window.location.href='criar_veterinario.jsp'">
            ➕ Criar Novo Veterinário
        </button>
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_admin.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>

    <% if (veterinarios == null || veterinarios.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">🩺</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Nenhum veterinário encontrado</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem; margin-bottom: 20px;">
            Ainda não existem médicos veterinários registados no sistema.
        </p>
        <button type="button"
                class="btn-submit"
                onclick="window.location.href='criar_veterinario.jsp'"
                style="margin-top: 10px;">
            ➕ Registar Primeiro Veterinário
        </button>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de veterinários:</strong> <%= veterinarios.size() %> profissional(is) registado(s)
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>🆔 Número de Licença (CPV)</th>
                <th>👨‍⚕️ Nome</th>
                <th>⚙️ Ações</th>
            </tr>
            </thead>
            <tbody>
            <% for (Veterinario vet : veterinarios) { %>
            <tr>
                <td style="text-align: center;">
                    <span style="background: var(--bg-input); padding: 6px 12px; border-radius: var(--radius-sm); font-weight: 600; font-family: monospace;">
                        <%= vet.getNlicenca() %>
                    </span>
                </td>
                <td style="font-weight: 600; color: var(--primary);">
                    Dr. <%= vet.getNome() %>
                </td>
                <td class="actions" style="white-space: nowrap;">
                    <!-- VER PERFIL -->
                    <button type="button"
                            onclick="window.location.href='veterinario?action=view&licenca=<%= vet.getNlicenca() %>'"
                            style="background: #3b82f6; color: white; padding: 8px 14px; border: none; border-radius: var(--radius-sm); cursor: pointer; font-size: 0.85rem; font-weight: 600; margin-right: 5px; transition: all 0.2s ease;"
                            title="Ver perfil profissional">
                        👁️ Ver
                    </button>

                    <!-- EDITAR (Requisito 4.1) -->
                    <button type="button"
                            onclick="window.location.href='editar_veterinario.jsp?licenca=<%= vet.getNlicenca() %>'"
                            style="background: #f59e0b; color: white; padding: 8px 14px; border: none; border-radius: var(--radius-sm); cursor: pointer; font-size: 0.85rem; font-weight: 600; transition: all 0.2s ease;"
                            title="Editar dados (Req. 4.1)">
                        ✏️ Editar
                    </button>

                    <!-- NOTA: Botão "Agendamentos" removido para Gerente -->
                    <!-- Gerente não tem permissão para ver agendamentos individuais (ver requisitos 4.1-4.8) -->
                    <!-- Apenas Veterinários podem ver seus próprios agendamentos -->
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <!-- Info sobre permissões -->
    <div style="background: rgba(59, 130, 246, 0.15); border: 2px solid #3b82f6; padding: 15px; border-radius: var(--radius-md); margin-top: 20px;">
        <div style="display: flex; align-items: start; gap: 10px;">
            <div style="font-size: 1.3rem;">ℹ️</div>
            <div style="color: #93c5fd; line-height: 1.6;">
                <strong>Sobre as ações disponíveis:</strong><br>
                <span style="color: #bfdbfe;">
                    Como <strong>Gerente</strong>, pode <strong>visualizar perfis</strong> e <strong>editar dados</strong> dos veterinários (Requisito 4.1).<br>
                    Os agendamentos individuais são geridos pelos próprios veterinários quando acedem ao sistema.
                </span>
            </div>
        </div>
    </div>

    <% } %>
</div>

<style>
    .table-container {
        overflow-x: auto;
        border: 1px solid var(--border-color);
        border-radius: var(--radius-md);
    }

    .actions button:hover {
        transform: scale(1.05);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
    }
</style>
</body>
</html>
