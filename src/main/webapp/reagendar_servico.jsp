<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Servico, java.util.List, java.text.SimpleDateFormat" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Servico servico = (Servico) request.getAttribute("servico");
    List<String> listaClinicas = (List<String>) request.getAttribute("listaClinicas");

    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
    String dataHoraAtual = servico != null ? sdf.format(servico.getDataHora()) : "";
    String localidadeAtual = servico != null ? servico.getLocalidadeClinica() : "";
    int idAnimal = servico != null ? servico.getIdAnimal() : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Reagendar Serviço - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🔄 Reagendar Serviço</h1>
        <p class="subtitle">Alterar data, hora ou clínica do agendamento</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error" style="margin-bottom: 20px;">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="servico" method="post">
        <input type="hidden" name="action" value="reagendar">
        <input type="hidden" name="idAnimal" value="<%= idAnimal %>">

        <!-- Current Appointment Section - HIGH CONTRAST -->
        <div class="section">
            <h3>📌 Agendamento Atual</h3>
            <div style="background: rgba(220, 38, 38, 0.15); border: 2px solid #dc2626; padding: 20px; border-radius: var(--radius-md);">

                <div class="form-group">
                    <label for="dataHoraAntiga" style="color: #fca5a5; font-weight: 700; font-size: 1rem;">
                        📅 Data/Hora Atual:
                    </label>
                    <input type="datetime-local"
                           id="dataHoraAntiga"
                           name="dataHoraAntiga"
                           value="<%= dataHoraAtual %>"
                           required
                           readonly
                           style="background: rgba(0, 0, 0, 0.4); border: 2px solid #991b1b; cursor: not-allowed; color: #fecaca; font-weight: 600;">
                    <small style="color: #fca5a5; display: block; margin-top: 8px; font-weight: 500;">
                        ❌ Este agendamento será substituído
                    </small>
                </div>

                <div class="form-group">
                    <label for="localidadeAntiga" style="color: #fca5a5; font-weight: 700; font-size: 1rem;">
                        🏥 Clínica Atual:
                    </label>
                    <input type="text"
                           id="localidadeAntiga"
                           name="localidadeAntiga"
                           value="<%= localidadeAtual %>"
                           required
                           readonly
                           style="background: rgba(0, 0, 0, 0.4); border: 2px solid #991b1b; cursor: not-allowed; color: #fecaca; font-weight: 600;">
                </div>
            </div>
        </div>

        <!-- New Appointment Section - HIGH CONTRAST -->
        <div class="section">
            <h3>✨ Novo Agendamento</h3>
            <div style="background: rgba(16, 185, 129, 0.15); border: 2px solid #10b981; padding: 20px; border-radius: var(--radius-md);">

                <div class="form-group">
                    <label for="dataHoraNova" style="color: #6ee7b7; font-weight: 700; font-size: 1rem;">
                        📅 Nova Data/Hora: *
                    </label>
                    <input type="datetime-local"
                           id="dataHoraNova"
                           name="dataHoraNova"
                           required
                           style="background: rgba(0, 0, 0, 0.3); border: 2px solid #059669; color: #d1fae5; font-weight: 600;">
                    <small style="color: #6ee7b7; display: block; margin-top: 8px; font-weight: 500;">
                        ✅ Selecione a nova data e hora desejada
                    </small>
                </div>

                <div class="form-group">
                    <label for="localidadeNova" style="color: #6ee7b7; font-weight: 700; font-size: 1rem;">
                        🏥 Nova Clínica: *
                    </label>
                    <% if (listaClinicas != null && !listaClinicas.isEmpty()) { %>
                    <select id="localidadeNova"
                            name="localidadeNova"
                            required
                            style="background: rgba(0, 0, 0, 0.3); border: 2px solid #059669; color: #d1fae5; font-weight: 600;">
                        <% for (String clinica : listaClinicas) { %>
                        <option value="<%= clinica %>"
                                <%= clinica.equals(localidadeAtual) ? "selected" : "" %>
                                style="background: #1f2937; color: #d1fae5;">
                            <%= clinica %>
                        </option>
                        <% } %>
                    </select>
                    <% } else { %>
                    <input type="text"
                           id="localidadeNova"
                           name="localidadeNova"
                           value="<%= localidadeAtual %>"
                           required
                           style="background: rgba(0, 0, 0, 0.3); border: 2px solid #059669; color: #d1fae5; font-weight: 600;">
                    <% } %>
                    <small style="color: #6ee7b7; display: block; margin-top: 8px; font-weight: 500;">
                        Pode escolher a mesma clínica ou outra diferente
                    </small>
                </div>
            </div>
        </div>

        <!-- Info Box - HIGH CONTRAST -->
        <div style="background: rgba(59, 130, 246, 0.15); border: 2px solid #3b82f6; padding: 20px; border-radius: var(--radius-md); margin-bottom: 25px;">
            <div style="display: flex; align-items: start; gap: 12px;">
                <div style="font-size: 1.5rem;">ℹ️</div>
                <div>
                    <div style="color: #93c5fd; font-weight: 700; margin-bottom: 8px;">Importante:</div>
                    <div style="color: #bfdbfe; line-height: 1.6;">
                        Ao confirmar o reagendamento, o agendamento atual será <strong
                            style="color: #fff;">cancelado</strong> e
                        <strong style="color: #fff;">substituído</strong> pelo novo. Certifique-se de que a nova data e
                        hora
                        estão corretas antes de confirmar.
                    </div>
                </div>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit"
                    class="btn-submit"
                    style="background: linear-gradient(135deg, #10b981 0%, #059669 100%); border: 2px solid #10b981; font-weight: 700; font-size: 1rem;">
                ✅ Confirmar Reagendamento
            </button>
            <button type="button"
                    class="btn-cancel"
                    onclick="history.back()"
                    style="background: transparent; border: 2px solid var(--border-color); color: var(--text-main); font-weight: 600;">
                ❌ Cancelar
            </button>
        </div>
    </form>
</div>
</body>
</html>
