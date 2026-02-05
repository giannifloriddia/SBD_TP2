<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Animal, java.util.List" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Animal> animais = (List<Animal>) request.getAttribute("animais");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Gestão de Animais - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🐾 Gestão de Animais</h1>
        <p class="subtitle">Administração completa de registos de animais</p>
    </div>

    <div class="btn-group" style="margin-bottom: 20px;">
        <button type="button" class="btn-submit" onclick="window.location.href='animal?action=createForm'">
            ➕ Criar Novo Animal
        </button>
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_admin.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>

    <% if (animais == null || animais.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">🐕</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Nenhum animal registado</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem; margin-bottom: 20px;">
            O sistema ainda não possui animais registados. Crie o primeiro registo para começar.
        </p>
        <button type="button"
                class="btn-submit"
                onclick="window.location.href='animal?action=createForm'"
                style="margin-top: 10px;">
            ➕ Registar Primeiro Animal
        </button>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 20px;">
        📊 <strong>Total de animais:</strong> <%= animais.size() %> animal(is) no sistema
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>🆔 ID</th>
                <th>🐾 Nome</th>
                <th>🦴 Espécie</th>
                <th>🏷️ Raça</th>
                <th>⚥ Sexo</th>
                <th>⚖️ Peso (kg)</th>
                <th>👤 NIF Tutor</th>
                <th>⚙️ Ações</th>
            </tr>
            </thead>
            <tbody>
            <% for (Animal animal : animais) { %>
            <tr>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); font-weight: 600;">
                            <%= animal.getIdAnimal() %>
                        </span>
                </td>
                <td style="font-weight: 600; color: var(--primary);">
                    <%= animal.getNome() %>
                </td>
                <td><%= animal.getEspecie() %>
                </td>
                <td><%= animal.getRaca() %>
                </td>
                <td style="text-align: center;">
                        <span style="font-size: 1.1rem;">
                            <%= "M".equals(animal.getSexo()) ? "♂️" : "F".equals(animal.getSexo()) ? "♀️" : "❓" %>
                        </span>
                </td>
                <td style="text-align: right; font-weight: 600;">
                    <%= String.format("%.2f", animal.getPeso()) %>
                </td>
                <td style="text-align: center;">
                        <span style="background: var(--bg-input); padding: 4px 10px; border-radius: var(--radius-sm); font-family: monospace;">
                            <%= animal.getNifCliente() %>
                        </span>
                </td>
                <td class="actions" style="white-space: nowrap;">
                    <a href="animal?action=view&id=<%= animal.getIdAnimal() %>"
                       style="background: #3b82f6; color: white; padding: 6px 10px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.8rem; margin-right: 3px;">
                        👁️ Ver
                    </a>
                    <a href="editar_animal.jsp?id=<%= animal.getIdAnimal() %>"
                       style="background: #f59e0b; color: white; padding: 6px 10px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.8rem; margin-right: 3px;">
                        ✏️ Editar
                    </a>
                    <a href="servico?action=histAnimal&id=<%= animal.getIdAnimal() %>"
                       style="background: var(--primary); color: white; padding: 6px 10px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.8rem; margin-right: 3px;">
                        📝 Histórico
                    </a>
                    <a href="relatorio?action=idadeAnimal&id=<%= animal.getIdAnimal() %>"
                       style="background: #8b5cf6; color: white; padding: 6px 10px; border-radius: var(--radius-sm); text-decoration: none; font-size: 0.8rem;">
                        📊 Idade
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
