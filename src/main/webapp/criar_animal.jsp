<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Tutor" %>
<%
    List<String[]> listaRacas = (List<String[]>) request.getAttribute("listaRacas");
    List<Tutor> listaTutores = (List<Tutor>) request.getAttribute("listaTutores");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Criar Novo Animal - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🐾 Criar Novo Animal</h1>
        <p class="subtitle">Registo de animal no sistema VetCare</p>
    </div>

    <% if (errorMessage != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= errorMessage %>
    </div>
    <% } %>

    <form action="animal" method="post" enctype="multipart/form-data">
        <input type="hidden" name="action" value="create">

        <!-- Tutor -->
        <div class="section">
            <h3>👤 Tutor Responsável</h3>
            <div class="form-group">
                <label for="nifCliente">Dono do Animal: *</label>
                <select id="nifCliente" name="nifCliente" required>
                    <option value="">-- Selecione um tutor --</option>
                    <% if (listaTutores != null) {
                        for (Tutor t : listaTutores) { %>
                    <option value="<%= t.getNif() %>">
                        <%= t.getNif() %> - <%= t.getNomeCompleto() %> (<%= t.getDistrito() %>)
                    </option>
                    <% }
                    } %>
                </select>
                <small style="color: var(--text-muted);">
                    Não encontra o tutor?
                    <a href="tutor?action=createForm" target="_blank" class="link-warning">
                        Criar novo tutor primeiro
                    </a>
                </small>
            </div>
        </div>

        <!-- Dados do Animal -->
        <div class="section">
            <h3>🐕 Dados do Animal</h3>

            <div class="form-group">
                <label for="nome">Nome: *</label>
                <input type="text" id="nome" name="nome" required maxlength="50" placeholder="Ex: Max, Luna, Bobby">
            </div>

            <div class="form-group">
                <label for="racaEspecie">🧬 Raça e Espécie: *</label>
                <select id="racaEspecie" name="racaEspecie" required>
                    <option value="">-- Selecione --</option>
                    <% if (listaRacas != null) {
                        for (String[] raca : listaRacas) { %>
                    <option value="<%= raca[0] %>|<%= raca[1] %>">
                        <%= raca[0] %> (<%= raca[1] %>)
                    </option>
                    <% }
                    } %>
                </select>
            </div>

            <div class="form-group">
                <label for="sexo">⚧ Sexo: *</label>
                <select id="sexo" name="sexo" required>
                    <option value="">-- Selecione --</option>
                    <option value="M">🐕 Macho</option>
                    <option value="F">🐈 Fêmea</option>
                </select>
            </div>

            <div class="form-group">
                <label for="dataNascimento">📅 Data de Nascimento: *</label>
                <input type="date" id="dataNascimento" name="dataNascimento" required>
            </div>

            <div class="form-group">
                <label for="peso">⚖️ Peso (kg): *</label>
                <input type="number" id="peso" name="peso" step="0.1" min="0" required placeholder="Ex: 15.5">
            </div>

            <div class="form-group">
                <label for="estadoReprodutivo">🩺 Estado Reprodutivo: *</label>
                <select id="estadoReprodutivo" name="estadoReprodutivo" required>
                    <option value="">-- Selecione --</option>
                    <option value="Intacto">Intacto</option>
                    <option value="Castrado">Castrado</option>
                    <option value="Esterilizado">Esterilizado</option>
                </select>
            </div>
        </div>

        <!-- Identificação -->
        <div class="section">
            <h3>💾 Identificação Eletrónica</h3>
            <div class="form-group">
                <label for="transponder">Nº Transponder (Microchip):</label>
                <input type="text" id="transponder" name="transponder" maxlength="15" placeholder="Ex: 900123456789012">
                <small style="color: var(--text-muted);">Formato ISO 11784/11785 - Campo opcional</small>
            </div>
        </div>

        <!-- Fotografia -->
        <div class="section">
            <h3>📷 Fotografia</h3>
            <div class="form-group">
                <label for="fotografia">Carregar Foto do Animal:</label>
                <input type="file"
                       id="fotografia"
                       name="fotografia"
                       accept="image/jpeg,image/png,image/gif">
                <small style="color: var(--text-muted);">Formatos aceites: JPG, PNG, GIF (máx. 10MB)</small>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Criar Animal</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>
</body>
</html>
