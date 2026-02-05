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
    <title>Consultar Idade - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>📊 Consultar Idade e Escalão Etário</h1>
        <p class="subtitle">Requisito 2.2 - Cálculo automático e detalhado de idade</p>
    </div>

    <div class="info-box" style="margin-bottom: 30px;">
        💡 <strong>O que será calculado:</strong> Idade completa do animal em dias, semanas, meses e anos, além do
        escalão etário correspondente (filhote, adulto, sénior).
    </div>

    <div class="section">
        <h3>🔍 Pesquisar Animal</h3>

        <form action="relatorio" method="get">
            <input type="hidden" name="action" value="idadeAnimal">

            <div class="form-group">
                <label for="idAnimal">🐾 ID do Animal: *</label>
                <input type="number"
                       id="idAnimal"
                       name="id"
                       placeholder="Digite o ID do animal para calcular idade"
                       required
                       min="1"
                       autofocus
                       style="font-size: 1rem; padding: 15px;">
                <small style="color: var(--text-muted);">A idade será calculada com base na data de nascimento
                    registada</small>
            </div>

            <div class="btn-group">
                <button type="submit" class="btn-submit">
                    🔍 Calcular Idade
                </button>
                <button type="button" class="btn-cancel" onclick="window.location.href='dashboard_vet.jsp'">
                    ← Voltar ao Dashboard
                </button>
            </div>
        </form>
    </div>

    <!-- Info adicional sobre escalões -->
    <div class="section">
        <h3>📋 Escalões Etários</h3>
        <div class="info-box">
            <p style="margin-bottom: 10px; color: var(--text-main);"><strong>Classificação por idade:</strong></p>
            <ul style="margin: 10px 0 0 20px; color: var(--text-muted);">
                <li><strong>🐶 Filhote/Cachorro:</strong> 0 a 2 anos</li>
                <li><strong>🐕 Adulto:</strong> 2 a 7 anos</li>
                <li><strong>🦴 Sénior:</strong> 7+ anos</li>
            </ul>
            <p style="margin-top: 15px; color: var(--text-muted); font-size: 0.9rem;">
                <em>Nota: Os escalões podem variar ligeiramente conforme a espécie e raça do animal</em>
            </p>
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
