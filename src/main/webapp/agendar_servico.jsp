<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, java.util.Objects, java.util.List, model.Veterinario, model.Animal" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String tipoUser = loggedUser.getTipoUser();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Agendar Serviço - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>📅 Agendar Serviço Veterinário</h1>
        <p class="subtitle">Preencha os dados para criar um novo agendamento</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="servico" method="post" onsubmit="return validarFormulario()">
        <input type="hidden" name="action" value="agendar">
        <input type="hidden" id="diaServico" name="diaServico">

        <!-- Tipo de Serviço -->
        <div class="section">
            <h3>🩺 Tipo de Serviço</h3>
            <div class="form-group">
                <label for="tipoServico">Serviço: *</label>
                <select id="tipoServico" name="tipoServico" required onchange="atualizarDetalhes()">
                    <option value="">-- Selecione o tipo de serviço --</option>
                    <option value="consulta">🩺 Consulta</option>
                    <% if (!Objects.equals(tipoUser, "Cliente")) { %>
                    <option value="cirurgia">🔪 Cirurgia</option>
                    <option value="vacinacao">💉 Vacinação</option>
                    <option value="desparasitacao">🐛 Desparasitação</option>
                    <option value="exame-fisico">📊 Exame Físico</option>
                    <option value="exame-complementar">🔬 Exame Complementar</option>
                    <option value="tratamento-terapeutico">💊 Tratamento Terapêutico</option>
                    <% } %>
                </select>
            </div>
        </div>

        <!-- Campos Específicos (aparecem dinamicamente) -->
        <div id="camposEspecificos">
            <div class="section">
                <h3 id="tituloEspecificos"></h3>
                <div id="containerCampos"></div>
            </div>
        </div>

        <!-- Animal e Agendamento -->
        <div class="section">
            <h3>🐾 Animal e Data</h3>

            <div class="form-group">
                <label for="idAnimal">Animal: *</label>
                <select id="idAnimal" name="idAnimal" required>
                    <option value="">-- Selecione o Animal --</option>
                    <%
                        List<Animal> animais = (List<Animal>) request.getAttribute("listaAnimais");
                        List<Animal> animaisTutor = (List<Animal>) request.getAttribute("listaAnimaisTutor");
                        if (animais != null && !tipoUser.equals("Cliente")) {
                            for (Animal a : animais) {
                    %>
                    <option value="<%= a.getIdAnimal() %>">
                        <%= a.getNome() %> (<%= a.getEspecie() %> - <%= a.getRaca() %>)
                    </option>
                    <% }
                    } else if (animaisTutor != null && tipoUser.equals("Cliente")) {
                        for (Animal a : animaisTutor) {
                    %>
                    <option value="<%= a.getIdAnimal() %>">
                        <%= a.getNome() %> (<%= a.getEspecie() %> - <%= a.getRaca() %>)
                    </option>
                    <% }
                    }
                    %>
                </select>
            </div>

            <div class="form-group">
                <label for="dataHora">📅 Data e Hora: *</label>
                <input type="datetime-local" id="dataHora" name="dataHora" required>
                <small style="color: var(--text-muted);">Selecione uma data futura</small>
            </div>
        </div>

        <!-- Clínica e Veterinário -->
        <div class="section">
            <h3>🏥 Clínica e Profissional</h3>

            <div class="form-group">
                <label for="localidade">Clínica: *</label>
                <select id="localidade" name="localidade" required>
                    <option value="">-- Selecione a Clínica --</option>
                    <%
                        List<String> clinicas = (List<String>) request.getAttribute("listaClinicas");
                        if (clinicas != null) {
                            for (String c : clinicas) {
                    %>
                    <option value="<%= c %>"><%= c %>
                    </option>
                    <% }
                    }
                    %>
                </select>
            </div>

            <div class="form-group">
                <label for="veterinario">🩺 Veterinário Responsável: *</label>
                <select id="veterinario" name="veterinario" required>
                    <option value="">-- Selecione o Veterinário --</option>
                    <%
                        List<Veterinario> vets = (List<Veterinario>) request.getAttribute("listaVets");
                        if (vets != null) {
                            for (Veterinario v : vets) {
                    %>
                    <option value="<%= v.getNlicenca() %>">
                        <%= v.getNome() %> (CPV: <%= v.getNlicenca() %>)
                    </option>
                    <% }
                    }
                    %>
                </select>
            </div>
        </div>

        <!-- Detalhes do Serviço -->
        <div class="section">
            <h3>📝 Detalhes do Serviço</h3>

            <div class="form-group">
                <label for="descricao">Descrição: *</label>
                <textarea id="descricao"
                          name="descricao"
                          required
                          rows="4"
                          placeholder="Descreva o motivo da consulta ou serviço..."></textarea>
            </div>

            <div class="form-group">
                <label for="custo">💰 Custo (€): *</label>
                <input type="number"
                       id="custo"
                       name="custo"
                       step="0.01"
                       min="0"
                       required
                       placeholder="0.00">
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">✅ Confirmar Agendamento</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>

<script>
    function atualizarDetalhes() {
        const selectElement = document.getElementById('tipoServico');
        if (selectElement) {
            mostrarCamposEspecificos(selectElement.value);
        }
    }

    function mostrarCamposEspecificos(tipo) {
        const secao = document.getElementById('camposEspecificos');
        const titulo = document.getElementById('tituloEspecificos');
        const container = document.getElementById('containerCampos');

        let html = '';

        switch (tipo) {
            case 'consulta':
                titulo.textContent = '🩺 Dados da Consulta';
                html = `
                    <div class="form-group">
                        <label for="motivo">Motivo da Consulta: *</label>
                        <textarea id="motivo" name="motivo" required placeholder="Ex: Check-up anual, sintomas de doença..."></textarea>
                    </div>
                    <div class="form-group">
                        <label for="diagnostico">Diagnóstico: *</label>
                        <textarea id="diagnostico" name="diagnostico" required placeholder="Diagnóstico preliminar ou confirmado"></textarea>
                    </div>
                    <div class="form-group">
                        <label for="sintomas">Sintomas (separados por vírgula):</label>
                        <input type="text" id="sintomas" name="sintomas" placeholder="Ex: febre, vómito, letargia">
                        <small style="color: var(--text-muted);">Opcional: separe múltiplos sintomas com vírgula</small>
                    </div>
                    <div class="form-group">
                        <label for="medicacao">Medicação Prescrita (separada por vírgula):</label>
                        <input type="text" id="medicacao" name="medicacao" placeholder="Ex: amoxicilina, paracetamol">
                        <small style="color: var(--text-muted);">Opcional: separe múltiplas medicações com vírgula</small>
                    </div>`;
                break;

            case 'vacinacao':
                titulo.textContent = '💉 Dados da Vacinação';
                html = `
                    <div class="form-group">
                        <label for="fabricante">Fabricante: *</label>
                        <input type="text" id="fabricante" name="fabricante" required placeholder="Ex: Zoetis, MSD">
                    </div>
                    <div class="form-group">
                        <label for="tipoVacina">Tipo de Vacina: *</label>
                        <select id="tipoVacina" name="tipo" required>
                            <option value="">-- Selecione --</option>
                            <option value="Polivalente">Óctupla/Polivalente</option>
                            <option value="Antirábica">Antirábica</option>
                            <option value="Leishmaniose">Leishmaniose</option>
                            <option value="Felína Tripla">Felína Tripla</option>
                            <option value="Outras">Outras</option>
                        </select>
                    </div>`;
                break;

            case 'cirurgia':
                titulo.textContent = '🔪 Dados da Cirurgia';
                html = `
                    <div class="form-group">
                        <label for="tipoCirurgia">Tipo de Cirurgia: *</label>
                        <select id="tipoCirurgia" name="tipo" required>
                            <option value="">-- Selecione --</option>
                            <option value="Castração">Castração/Esterilização</option>
                            <option value="Ortopedia">Ortopedia</option>
                            <option value="Geral">Cirurgia Geral</option>
                            <option value="Dentária">Dentária</option>
                            <option value="Outras">Outras</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="notaPos">Nota Pós-Operatória:</label>
                        <textarea id="notaPos" name="notaPos" placeholder="Cuidados pós-operatórios..."></textarea>
                    </div>`;
                break;

            case 'exame-fisico':
                titulo.textContent = '📊 Dados do Exame Físico';
                html = `
                    <div class="form-group">
                        <label for="temperatura">🌡️ Temperatura (°C): *</label>
                        <input type="number" id="temperatura" name="temperatura" step="0.01" min="35" max="42" required placeholder="Ex: 38.5">
                    </div>
                    <div class="form-group">
                        <label for="freqRespiratoria">💨 Frequência Respiratória (rpm): *</label>
                        <input type="number" id="freqRespiratoria" name="freqRespiratoria" step="0.1" min="0" required placeholder="Ex: 20">
                    </div>
                    <div class="form-group">
                        <label for="freqCardiaca">❤️ Frequência Cardíaca (bpm): *</label>
                        <input type="number" id="freqCardiaca" name="freqCardiaca" step="0.1" min="0" required placeholder="Ex: 80">
                    </div>
                    <div class="form-group">
                        <label for="peso">⚖️ Peso (kg): *</label>
                        <input type="number" id="peso" name="peso" step="0.1" min="0" required placeholder="Ex: 15.5">
                    </div>`;
                break;

            case 'desparasitacao':
                titulo.textContent = '🐛 Dados da Desparasitação';
                html = `
                    <div class="form-group">
                        <label for="tipoDesparasitacao">Tipo: *</label>
                        <select id="tipoDesparasitacao" name="tipoDesparasitacao" required>
                            <option value="">-- Selecione --</option>
                            <option value="Interna">Interna</option>
                            <option value="Externa">Externa</option>
                            <option value="Interna e Externa">Interna e Externa</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="produtos">Produtos Usados (separados por vírgula):</label>
                        <input type="text" id="produtos" name="produtos" placeholder="Ex: Bravecto, Milbemax">
                        <small style="color: var(--text-muted);">Opcional: separe múltiplos produtos com vírgula</small>
                    </div>`;
                break;

            case 'exame-complementar':
                titulo.textContent = '🔬 Dados do Exame Complementar';
                html = `
                    <div class="form-group">
                        <label for="tipoExame">Tipo de Exame: *</label>
                        <select id="tipoExame" name="tipoExame" required>
                            <option value="">-- Selecione --</option>
                            <option value="Radiografia">Radiografia</option>
                            <option value="Ecografia">Ecografia</option>
                            <option value="Análises Sanguíneas">Análises Sanguíneas</option>
                            <option value="Outros">Outros</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="resultado">Resultado do Exame:</label>
                        <textarea id="resultado" name="resultado" placeholder="Opcional: resultados preliminares"></textarea>
                    </div>`;
                break;

            case 'tratamento-terapeutico':
                titulo.textContent = '💊 Dados do Tratamento';
                html = `
                    <div class="form-group">
                        <label for="descricaoTratamento">Descrição: *</label>
                        <textarea id="descricaoTratamento" name="descricaoTratamento" required placeholder="Descreva o tratamento..."></textarea>
                    </div>`;
                break;

            default:
                secao.style.display = 'none';
                return;
        }

        container.innerHTML = html;
        secao.style.display = 'block';
    }

    function validarFormulario() {
        const tipo = document.getElementById('tipoServico').value;
        if (!tipo) {
            alert('⚠️ Por favor, selecione o tipo de serviço!');
            return false;
        }

        const dataHora = document.getElementById('dataHora').value;
        if (!dataHora) {
            alert('⚠️ Por favor, selecione data e hora!');
            return false;
        }

        const dataEscolhida = new Date(dataHora);
        const agora = new Date();
        if (dataEscolhida <= agora) {
            alert('⚠️ A data deve ser no futuro!');
            return false;
        }

        // Preenche o campo oculto diaServico
        const dia = dataHora.split('T')[0];
        document.getElementById('diaServico').value = dia;

        return true;
    }

    document.addEventListener('DOMContentLoaded', function () {
        const dataInput = document.getElementById('dataHora');
        const agora = new Date();
        agora.setMinutes(agora.getMinutes() - agora.getTimezoneOffset());
        dataInput.min = agora.toISOString().slice(0, 16);
    });
</script>
</body>
</html>
