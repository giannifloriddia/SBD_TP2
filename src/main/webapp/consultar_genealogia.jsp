<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Veterinario".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Consultar Árvore Genealógica - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🌳 Consultar Árvore Genealógica</h1>
        <p class="subtitle">Requisito 2.3 - Visualização da filiação do animal</p>
    </div>

    <div class="info-box" style="margin-bottom: 30px;">
        💡 <strong>O que será apresentado:</strong> Árvore genealógica completa mostrando a filiação do animal (pai e
        mãe) registada no sistema, com visualização hierárquica.
    </div>

    <div class="section">
        <h3>🔍 Pesquisar Animal</h3>

        <form action="relatorio" method="get">
            <input type="hidden" name="action" value="arvoreGenealogica">

            <div class="form-group">
                <label for="idAnimal">🐾 ID do Animal: *</label>
                <input type="number"
                       id="idAnimal"
                       name="id"
                       placeholder="Digite o ID do animal para consultar"
                       required
                       min="1"
                       autofocus
                       style="font-size: 1rem; padding: 15px;">
                <small style="color: var(--text-muted);">O ID pode ser encontrado na listagem de animais ou no
                    histórico</small>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn-submit">
                    🔍 Consultar Genealogia
                </button>
                <button type="button" class="btn-cancel" onclick="window.location.href='dashboard_vet.jsp'">
                    ← Voltar ao Dashboard
                </button>
            </div>
        </form>
    </div>

    <!-- Info adicional -->
    <div class="section">
        <h3>📋 Informações</h3>
        <div class="info-box">
            <ul style="margin: 10px 0 0 20px; color: var(--text-muted);">
                <li><strong>Visualização hierárquica:</strong> A árvore será apresentada com o animal selecionado e seus
                    ascendentes
                </li>
                <li><strong>Navegação:</strong> Utilize o scroll horizontal para ver toda a árvore genealógica</li>
                <li><strong>Dados mostrados:</strong> Nome, raça, e relação familiar de cada animal</li>
            </ul>
        </div>
    </div>
</div>

<script>
    // Focus automático e validação
    document.getElementById('idAnimal').focus();

    document.querySelector('form').addEventListener('submit', function (e) {
        const idAnimal = document.getElementById('idAnimal').value;

        if (!idAnimal || idAnimal < 1) {
            e.preventDefault();
            alert('⚠️ Por favor, digite um ID de animal válido (número maior que 0)!');
            return false;
        }
    });
</script>
</body>
</html>
