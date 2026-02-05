<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Animal, dao.AnimalDAO" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Buscar animal para preencher form
    int idAnimal = Integer.parseInt(request.getParameter("id"));
    AnimalDAO animalDAO = new AnimalDAO();
    Animal animal = animalDAO.getAnimalById(idAnimal);

    if (animal == null) {
        response.sendRedirect("lista_animais.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Animal - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>✏️ Editar Animal</h1>
        <p class="subtitle">Atualizar dados de <strong><%= animal.getNome() %>
        </strong></p>
    </div>

    <div class="info-box" style="margin-bottom: 20px;">
        🆔 <strong>ID do Animal:</strong> <%= animal.getIdAnimal() %> |
        🐾 <strong>Nome Atual:</strong> <%= animal.getNome() %>
    </div>

    <% if (animal.getFotografia() != null && !animal.getFotografia().isEmpty()) { %>
    <div class="animal-photo-small" style="text-align: center; margin-bottom: 25px;">
        <p style="color: var(--text-muted); margin-bottom: 10px;">📷 <strong>Fotografia Atual:</strong></p>
        <img src="<%= request.getContextPath() %>/<%= animal.getFotografia() %>"
             alt="Foto atual de <%= animal.getNome() %>"
             style="max-width: 200px; border-radius: var(--radius-md); border: 2px solid var(--border-color);">
    </div>
    <% } %>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="animal" method="post" enctype="multipart/form-data">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="idAnimal" value="<%= animal.getIdAnimal() %>">
        <input type="hidden" name="fotografiaExistente" value="<%= animal.getFotografia() %>">

        <!-- Tutor -->
        <div class="section">
            <h3>👤 Tutor Responsável</h3>
            <div class="form-group">
                <label for="nifCliente">NIF do Tutor: *</label>
                <input type="text"
                       id="nifCliente"
                       name="nifCliente"
                       required
                       maxlength="9"
                       pattern="[0-9]{9}"
                       value="<%= animal.getNifCliente() %>"
                       placeholder="9 dígitos">
            </div>
        </div>

        <!-- Identificação -->
        <div class="section">
            <h3>🐾 Identificação</h3>

            <div class="form-group">
                <label for="nome">Nome do Animal: *</label>
                <input type="text"
                       id="nome"
                       name="nome"
                       required
                       value="<%= animal.getNome() %>"
                       placeholder="Nome do animal">
            </div>

            <div class="form-group">
                <label for="especie">Espécie: *</label>
                <input type="text"
                       id="especie"
                       name="especie"
                       required
                       value="<%= animal.getEspecie() %>"
                       placeholder="Ex: Cão, Gato">
            </div>

            <div class="form-group">
                <label for="raca">Raça: *</label>
                <input type="text"
                       id="raca"
                       name="raca"
                       required
                       value="<%= animal.getRaca() %>"
                       placeholder="Ex: Labrador, Persa">
            </div>
        </div>

        <!-- Características -->
        <div class="section">
            <h3>🔍 Características</h3>

            <div class="form-group">
                <label for="sexo">Sexo: *</label>
                <select id="sexo" name="sexo" required>
                    <option value="M" <%= "M".equals(animal.getSexo()) ? "selected" : "" %>>🐕 Macho</option>
                    <option value="F" <%= "F".equals(animal.getSexo()) ? "selected" : "" %>>🐈 Fêmea</option>
                    <option value="X" <%= "X".equals(animal.getSexo()) ? "selected" : "" %>>❓ Indeterminado</option>
                </select>
            </div>

            <div class="form-group">
                <label for="dataNascimento">📅 Data de Nascimento: *</label>
                <input type="date"
                       id="dataNascimento"
                       name="dataNascimento"
                       required
                       value="<%= animal.getDataNascimento() %>">
            </div>

            <div class="form-group">
                <label for="peso">⚖️ Peso (kg): *</label>
                <input type="number"
                       id="peso"
                       name="peso"
                       step="0.01"
                       min="0"
                       required
                       value="<%= animal.getPeso() %>"
                       placeholder="Ex: 15.5">
            </div>

            <div class="form-group">
                <label for="estadoReprodutivo">🩺 Estado Reprodutivo: *</label>
                <select id="estadoReprodutivo" name="estadoReprodutivo" required>
                    <option value="Intacto" <%= "Intacto".equals(animal.getEstadoReprodutivo()) ? "selected" : "" %>>
                        Intacto
                    </option>
                    <option value="Castrado" <%= "Castrado".equals(animal.getEstadoReprodutivo()) ? "selected" : "" %>>
                        Castrado
                    </option>
                    <option value="Esterilizado" <%= "Esterilizado".equals(animal.getEstadoReprodutivo()) ? "selected" : "" %>>
                        Esterilizado
                    </option>
                </select>
            </div>
        </div>

        <!-- Identificação Eletrónica -->
        <div class="section">
            <h3>💾 Identificação Eletrónica</h3>
            <div class="form-group">
                <label for="transponder">Número Transponder (Microchip):</label>
                <input type="text"
                       id="transponder"
                       name="transponder"
                       maxlength="15"
                       value="<%= animal.getnTransponder() != null ? animal.getnTransponder() : "" %>"
                       placeholder="Opcional - ISO 11784/11785">
            </div>
        </div>

        <!-- Fotografia -->
        <div class="section">
            <h3>📷 Fotografia</h3>
            <div class="form-group">
                <label for="fotografia">🔄 Alterar Fotografia:</label>
                <input type="file"
                       id="fotografia"
                       name="fotografia"
                       accept="image/jpeg,image/png,image/gif">
                <small style="color: var(--text-muted);">
                    Deixe vazio para manter a foto atual. Formatos aceites: JPG, PNG, GIF
                </small>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Guardar Alterações</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>
</body>
</html>
