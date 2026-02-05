<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Animal" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Animal animal = (Animal) request.getAttribute("animal");
    if (animal == null) {
        response.sendRedirect("lista_animais.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Detalhes do Animal - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🐾 Ficha do Animal</h1>
        <p class="subtitle"><strong><%= animal.getNome() %>
        </strong> - <%= animal.getRaca() %> (<%= animal.getEspecie() %>)</p>
    </div>

    <!-- Fotografia -->
    <% if (animal.getFotografia() != null && !animal.getFotografia().isEmpty()) { %>
    <div class="animal-photo" style="text-align: center; margin-bottom: 30px;">
        <img src="<%= request.getContextPath() %>/<%= animal.getFotografia() %>"
             alt="Foto de <%= animal.getNome() %>">
    </div>
    <% } else { %>
    <div class="info-box" style="text-align: center;">
        📷 <em>Sem fotografia disponível para este animal</em>
    </div>
    <% } %>

    <!-- Dados do Animal -->
    <div class="section">
        <h3>📋 Informação Geral</h3>
        <div class="detail-grid">
            <div class="detail-item">
                <div class="detail-label">ID Animal</div>
                <div class="detail-value"><%= animal.getIdAnimal() %>
                </div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Nome</div>
                <div class="detail-value"><%= animal.getNome() %>
                </div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Espécie</div>
                <div class="detail-value"><%= animal.getEspecie() %>
                </div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Raça</div>
                <div class="detail-value"><%= animal.getRaca() %>
                </div>
            </div>
        </div>
    </div>

    <!-- Características -->
    <div class="section">
        <h3>🔍 Características</h3>
        <div class="detail-grid">
            <div class="detail-item">
                <div class="detail-label">Sexo</div>
                <div class="detail-value"><%= animal.getSexo().equals("M") ? "🐕 Macho" : "🐈 Fêmea" %>
                </div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Data Nascimento</div>
                <div class="detail-value"><%= animal.getDataNascimento() %>
                </div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Peso</div>
                <div class="detail-value">⚖️ <%= String.format("%.2f kg", animal.getPeso()) %>
                </div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Estado Reprodutivo</div>
                <div class="detail-value"><%= animal.getEstadoReprodutivo() %>
                </div>
            </div>
        </div>
    </div>

    <!-- Identificação -->
    <div class="section">
        <h3>💾 Identificação</h3>
        <div class="detail-grid">
            <% if (animal.getnTransponder() != null && !animal.getnTransponder().isEmpty()) { %>
            <div class="detail-item">
                <div class="detail-label">Transponder (Microchip)</div>
                <div class="detail-value"><%= animal.getnTransponder() %>
                </div>
            </div>
            <% } else { %>
            <div class="detail-item">
                <div class="detail-label">Transponder (Microchip)</div>
                <div class="detail-value"><em style="color: var(--text-muted);">Sem microchip registado</em></div>
            </div>
            <% } %>

            <div class="detail-item">
                <div class="detail-label">NIF Tutor</div>
                <div class="detail-value"><%= animal.getNifCliente() %>
                </div>
            </div>
        </div>
    </div>

    <!-- Ações -->
    <div class="section">
        <h3>⚡ Ações Disponíveis</h3>
        <div class="menu">
            <a href="editar_animal.jsp?id=<%= animal.getIdAnimal() %>">
                <span class="menu-icon">✏️</span>
                <span class="menu-title">Editar Animal</span>
                <span class="menu-desc">Atualizar informações</span>
            </a>

            <a href="servico?action=histAnimal&id=<%= animal.getIdAnimal() %>">
                <span class="menu-icon">📝</span>
                <span class="menu-title">Histórico Clínico</span>
                <span class="menu-desc">Ver consultas anteriores</span>
            </a>

            <a href="relatorio?action=idadeAnimal&id=<%= animal.getIdAnimal() %>">
                <span class="menu-icon">📊</span>
                <span class="menu-title">Calcular Idade</span>
                <span class="menu-desc">Idade detalhada</span>
            </a>

            <a href="relatorio?action=arvoreGenealogica&id=<%= animal.getIdAnimal() %>">
                <span class="menu-icon">🌳</span>
                <span class="menu-title">Árvore Genealógica</span>
                <span class="menu-desc">Ver ascendência</span>
            </a>
        </div>
    </div>

    <div class="btn-group" style="margin-top: 30px;">
        <button type="button" class="btn-back" onclick="history.back()">← Voltar</button>
    </div>
</div>
</body>
</html>
