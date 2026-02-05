<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Veterinario".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Receber número de licença da URL
    int nLicenca = Integer.parseInt(request.getParameter("vet"));

    // Dados do serviço a completar
    String dataHora = request.getParameter("dataHora");
    String localidade = request.getParameter("localidade");
    int idAnimal = Integer.parseInt(request.getParameter("idAnimal"));
    String descricaoServico = request.getParameter("descricao");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Registar Consulta - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🩺 Registar Consulta</h1>
        <p class="subtitle">Requisito 2.5 - Atualizar histórico clínico do animal</p>
    </div>

    <!-- Service Info Box -->
    <div class="info-box" style="background: #dbeafe; border-left: 4px solid #3b82f6; margin-bottom: 25px;">
        <h3 style="color: #1e40af; margin-bottom: 15px;">📋 Informações do Agendamento</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
            <div>
                <div style="color: #60a5fa; font-size: 0.85rem; margin-bottom: 5px;">📝 Serviço</div>
                <div style="font-weight: 600; color: #1e3a8a;"><%= descricaoServico %>
                </div>
            </div>
            <div>
                <div style="color: #60a5fa; font-size: 0.85rem; margin-bottom: 5px;">📅 Data/Hora</div>
                <div style="font-weight: 600; color: #1e3a8a;"><%= dataHora %>
                </div>
            </div>
            <div>
                <div style="color: #60a5fa; font-size: 0.85rem; margin-bottom: 5px;">🐾 Animal ID</div>
                <div style="font-weight: 600; color: #1e3a8a;"><%= idAnimal %>
                </div>
            </div>
            <div>
                <div style="color: #60a5fa; font-size: 0.85rem; margin-bottom: 5px;">🏥 Clínica</div>
                <div style="font-weight: 600; color: #1e3a8a;"><%= localidade %>
                </div>
            </div>
        </div>
    </div>

    <!-- FORMULÁRIO DE REGISTRO DE CONSULTA -->
    <form action="servico" method="post">
        <input type="hidden" name="action" value="registrarConsulta">
        <input type="hidden" name="dataHora" value="<%= dataHora %>">
        <input type="hidden" name="localidade" value="<%= localidade %>">
        <input type="hidden" name="idAnimal" value="<%= idAnimal %>">

        <!-- Informações Clínicas -->
        <div class="section">
            <h3>📋 Informações Clínicas</h3>

            <div class="form-group">
                <label for="motivo">📝 Motivo da Consulta:</label>
                <input type="text"
                       id="motivo"
                       name="motivo"
                       placeholder="Ex: Check-up de rotina, vacinação, emergência"
                       maxlength="100">
            </div>

            <div class="form-group">
                <label for="sintomas">🤒 Sintomas Observados:</label>
                <textarea id="sintomas"
                          name="sintomas"
                          rows="3"
                          placeholder="Ex: Tosse, febre, letargia, falta de apetite (separados por vírgula)"></textarea>
                <small style="color: var(--text-muted);">💡 Separe múltiplos sintomas com vírgulas</small>
            </div>

            <div class="form-group">
                <label for="diagnostico">🔬 Diagnóstico: *</label>
                <textarea id="diagnostico"
                          name="diagnostico"
                          rows="4"
                          required
                          placeholder="Descrição detalhada do diagnóstico clínico após exame"></textarea>
            </div>

            <div class="form-group">
                <label for="medicacao">💊 Medicação Prescrita:</label>
                <textarea id="medicacao"
                          name="medicacao"
                          rows="3"
                          placeholder="Ex: Antibiótico Amoxicilina 500mg 2x/dia, Analgésico (separados por vírgula)"></textarea>
                <small style="color: var(--text-muted);">💡 Separe múltiplos medicamentos com vírgulas</small>
            </div>

            <div class="form-group">
                <label for="notas">📝 Notas Adicionais:</label>
                <textarea id="notas"
                          name="notas"
                          rows="3"
                          placeholder="Observações relevantes, recomendações, follow-up necessário, etc."></textarea>
            </div>
        </div>

        <!-- Exame Físico -->
        <div class="section">
            <h3>🩺 Exame Físico (Opcional)</h3>
            <p style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 20px;">
                Preencha os sinais vitais e parâmetros físicos observados durante o exame
            </p>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                <div class="form-group">
                    <label for="temperatura">🌡️ Temperatura (°C):</label>
                    <input type="number"
                           id="temperatura"
                           name="temperatura"
                           step="0.1"
                           min="35"
                           max="42"
                           placeholder="Ex: 38.5">
                    <small style="color: var(--text-muted);">Normal: 38.0 - 39.0°C</small>
                </div>

                <div class="form-group">
                    <label for="peso">⚖️ Peso (kg):</label>
                    <input type="number"
                           id="peso"
                           name="peso"
                           step="0.1"
                           min="0"
                           placeholder="Ex: 25.5">
                    <small style="color: var(--text-muted);">Registar peso atual</small>
                </div>

                <div class="form-group">
                    <label for="freqCardiaca">❤️ Freq. Cardíaca (bpm):</label>
                    <input type="number"
                           id="freqCardiaca"
                           name="freqCardiaca"
                           min="0"
                           placeholder="Ex: 80">
                    <small style="color: var(--text-muted);">Normal: 60-140 bpm</small>
                </div>

                <div class="form-group">
                    <label for="freqRespiratoria">🫁 Freq. Respiratória (rpm):</label>
                    <input type="number"
                           id="freqRespiratoria"
                           name="freqRespiratoria"
                           min="0"
                           placeholder="Ex: 20">
                    <small style="color: var(--text-muted);">Normal: 10-30 rpm</small>
                </div>
            </div>
        </div>

        <!-- Important Note -->
        <div class="info-box" style="background: #fef3c7; border-left: 4px solid #f59e0b; margin-bottom: 25px;">
            ⚠️ <strong>Importante:</strong> Ao registar esta consulta, o serviço será automaticamente marcado como
            "Realizado" no sistema. Certifique-se de que todas as informações estão corretas antes de submeter.
        </div>

        <!-- Botões -->
        <div class="btn-group">
            <button type="submit" class="btn-submit">
                ✅ Registar e Marcar como Realizado
            </button>
            <a href="servico?action=listVet&vet=<%= nLicenca %>"
               class="btn-cancel">
                ❌ Cancelar
            </a>
        </div>
    </form>
</div>
</body>
</html>
