<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Servico, java.util.List, java.text.SimpleDateFormat" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Cliente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Servico> servicosAgendados = (List<Servico>) request.getAttribute("servicosAgendados");
    List<String> listaClinicas = (List<String>) request.getAttribute("listaClinicas");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
    SimpleDateFormat sdfDisplay = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Reagendar Consultas - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🔄 Reagendar Consultas</h1>
        <p class="subtitle">Gerir os seus agendamentos pendentes</p>
    </div>

    <% if (request.getAttribute("successMessage") != null) { %>
    <div class="success"
         style="background: #d1fae5; border-left: 4px solid #10b981; padding: 15px; border-radius: var(--radius-md); margin-bottom: 20px; color: #065f46;">
        <strong>✅ Sucesso:</strong> <%= request.getAttribute("successMessage") %>
    </div>
    <% } %>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error" style="margin-bottom: 20px;">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <% if (servicosAgendados == null || servicosAgendados.isEmpty()) { %>
    <div class="info-box" style="text-align: center; padding: 60px 20px;">
        <div style="font-size: 5rem; margin-bottom: 20px;">📭</div>
        <p style="color: var(--text-main); font-size: 1.2rem; margin-bottom: 10px;">
            <strong>Sem consultas agendadas</strong>
        </p>
        <p style="color: var(--text-muted); font-size: 0.95rem; margin-bottom: 20px;">
            Não tem consultas pendentes para reagendar neste momento.
        </p>
        <button type="button"
                class="btn-back"
                onclick="window.location.href='dashboard_cliente.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>
    <% } else { %>

    <div class="info-box" style="margin-bottom: 25px;">
        📊 <strong>Total de consultas agendadas:</strong> <%= servicosAgendados.size() %> consulta(s) pendente(s)
    </div>

    <% for (Servico s : servicosAgendados) {
        String dataHoraStr = sdf.format(s.getDataHora());
        String dataHoraDisplay = sdfDisplay.format(s.getDataHora());
        String formId = "form_" + s.getDataHora().getTime();
    %>

    <!-- Service Card -->
    <div class="servico-card"
         style="background: var(--bg-surface); border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; margin-bottom: 20px;">

        <!-- Info Grid -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 20px;">
            <div>
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">📅 Data/Hora</div>
                <div style="font-weight: 600; color: var(--text-main);"><%= dataHoraDisplay %>
                </div>
            </div>
            <div>
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">🏥 Clínica</div>
                <div style="font-weight: 600; color: var(--primary);"><%= s.getLocalidadeClinica() %>
                </div>
            </div>
            <div>
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">📋 Serviço</div>
                <div style="font-weight: 600; color: var(--text-main);"><%= s.getDescricao() %>
                </div>
            </div>
            <div>
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">💰 Custo</div>
                <div style="font-weight: 600; color: var(--primary);"><%= String.format("%.2f€", s.getCusto()) %>
                </div>
            </div>
            <div>
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">🐾 Animal ID</div>
                <div style="font-weight: 600; color: var(--text-main);"><%= s.getIdAnimal() %>
                </div>
            </div>
            <div>
                <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">📊 Estado</div>
                <div>
                    <span style="background: #dbeafe; color: #1e40af; padding: 4px 10px; border-radius: var(--radius-sm); font-size: 0.85rem; font-weight: 600;">
                        <%= s.getEstado() %>
                    </span>
                </div>
            </div>
        </div>

        <!-- Action Buttons -->
        <div style="display: flex; gap: 10px; flex-wrap: wrap;">
            <button type="button"
                    onclick="toggleForm('<%= formId %>')"
                    style="background: var(--primary); color: white; padding: 10px 20px; border: none; border-radius: var(--radius-sm); font-weight: 600; cursor: pointer; transition: all 0.2s ease;">
                🔄 Reagendar
            </button>
            <form action="servico" method="post" style="display: inline-block; margin: 0;"
                  onsubmit="return confirm('⚠️ Tem certeza que deseja CANCELAR esta consulta?\n\nEsta ação não pode ser desfeita!');">
                <input type="hidden" name="action" value="rejeitar">
                <input type="hidden" name="dataHora" value="<%= dataHoraStr %>">
                <input type="hidden" name="localidade" value="<%= s.getLocalidadeClinica() %>">
                <button type="submit"
                        style="background: #ef4444; color: white; padding: 10px 20px; border: none; border-radius: var(--radius-sm); font-weight: 600; cursor: pointer; transition: all 0.2s ease;">
                    ❌ Cancelar Consulta
                </button>
            </form>
        </div>

        <!-- Inline Rescheduling Form (Hidden by default) -->
        <div id="<%= formId %>" class="reagendar-form"
             style="max-height: 0; overflow: hidden; transition: max-height 0.3s ease; margin-top: 0;">
            <div style="border-top: 2px dashed var(--border-color); margin-top: 20px; padding-top: 20px;">
                <h3 style="color: var(--text-main); margin-bottom: 15px;">📝 Novo Agendamento</h3>
                <form action="servico" method="post">
                    <input type="hidden" name="action" value="reagendar">
                    <input type="hidden" name="dataHoraAntiga" value="<%= dataHoraStr %>">
                    <input type="hidden" name="localidadeAntiga" value="<%= s.getLocalidadeClinica() %>">
                    <input type="hidden" name="idAnimal" value="<%= s.getIdAnimal() %>">

                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 15px; margin-bottom: 20px;">
                        <div class="form-group">
                            <label for="dataHoraNova_<%= formId %>">📅 Nova Data/Hora: *</label>
                            <input type="datetime-local"
                                   id="dataHoraNova_<%= formId %>"
                                   name="dataHoraNova"
                                   required
                                   style="width: 100%;">
                        </div>

                        <div class="form-group">
                            <label for="localidadeNova_<%= formId %>">🏥 Nova Clínica: *</label>
                            <select id="localidadeNova_<%= formId %>"
                                    name="localidadeNova"
                                    required
                                    style="width: 100%;">
                                <% for (String clinica : listaClinicas) { %>
                                <option value="<%= clinica %>" <%= clinica.equals(s.getLocalidadeClinica()) ? "selected" : "" %>>
                                    <%= clinica %>
                                </option>
                                <% } %>
                            </select>
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit"
                                style="background: #10b981; color: white; padding: 10px 20px; border: none; border-radius: var(--radius-sm); font-weight: 600; cursor: pointer;">
                            ✅ Confirmar Reagendamento
                        </button>
                        <button type="button"
                                onclick="toggleForm('<%= formId %>')"
                                style="background: #6b7280; color: white; padding: 10px 20px; border: none; border-radius: var(--radius-sm); font-weight: 600; cursor: pointer;">
                            ❌ Cancelar
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% } %>

    <div style="text-align: center; margin-top: 30px;">
        <button type="button"
                class="btn-back"
                onclick="window.location.href='dashboard_cliente.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>
    <% } %>
</div>

<script>
    function toggleForm(formId) {
        var form = document.getElementById(formId);
        var allForms = document.querySelectorAll('.reagendar-form');

        // Close all other forms
        allForms.forEach(function (f) {
            if (f.id !== formId) {
                f.style.maxHeight = '0';
                f.style.marginTop = '0';
            }
        });

        // Toggle current form
        if (form.style.maxHeight === '0px' || form.style.maxHeight === '') {
            form.style.maxHeight = '500px';
            form.style.marginTop = '20px';
        } else {
            form.style.maxHeight = '0';
            form.style.marginTop = '0';
        }
    }
</script>

<style>
    .servico-card {
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .servico-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    button:hover {
        transform: scale(1.02);
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
    }
</style>
</body>
</html>
