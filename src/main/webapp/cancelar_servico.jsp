<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html><html>
<head><title>Cancelar Serviço - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header"><h1>❌ Cancelar Serviço</h1>
        <p class="subtitle">Cancelamento de serviço agendado no sistema</p></div>
    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <!-- HIGH CONTRAST WARNING -->
    <div style="background: rgba(239, 68, 68, 0.2); border: 2px solid #ef4444; padding: 20px; border-radius: var(--radius-md); margin-bottom: 25px;">
        <div style="display: flex; align-items: center; gap: 15px;">
            <div style="font-size: 2.5rem;">⚠️</div>
            <div>
                <div style="color: #fca5a5; font-weight: 700; font-size: 1.1rem; margin-bottom: 5px;">
                    Atenção: Esta ação é permanente
                </div>
                <div style="color: #fecaca; line-height: 1.6;">
                    Esta ação irá cancelar <strong style="color: #fff;">permanentemente</strong> o serviço agendado.
                    O estado do serviço será alterado para "Cancelado" no sistema.
                </div>
            </div>
        </div>
    </div>

    <form action="servico" method="post">
        <input type="hidden" name="action" value="cancelar">

        <div class="section">
            <h3>📌 Dados do Serviço</h3>

            <div class="form-group">
                <label for="dataHora" style="color: #e5e7eb; font-weight: 600;">📅 Data e Hora do Serviço: *</label>
                <input type="datetime-local"
                       id="dataHora"
                       name="dataHora"
                       required
                       style="background: var(--bg-input); border: 2px solid var(--border-color); color: var(--text-main); font-weight: 500;">
                <small style="color: #9ca3af; display: block; margin-top: 8px;">
                    Formato: AAAA-MM-DD HH:MM (ex: 2025-12-25 14:30)
                </small>
            </div>

            <div class="form-group">
                <label for="localidade" style="color: #e5e7eb; font-weight: 600;">🏥 Clínica: *</label>
                <input type="text"
                       id="localidade"
                       name="localidade"
                       required
                       placeholder="Ex: Lisboa, Porto, Coimbra"
                       style="background: var(--bg-input); border: 2px solid var(--border-color); color: var(--text-main); font-weight: 500;">
            </div>
        </div>

        <div class="section">
            <h3>🐾 Identificação do Animal</h3>

            <div class="form-group">
                <label for="idAnimal" style="color: #e5e7eb; font-weight: 600;">ID do Animal: *</label>
                <input type="number"
                       id="idAnimal"
                       name="idAnimal"
                       required
                       min="1"
                       placeholder="Digite o ID do animal"
                       style="background: var(--bg-input); border: 2px solid var(--border-color); color: var(--text-main); font-weight: 500;">
                <small style="color: #9ca3af; display: block; margin-top: 8px;">
                    Este campo é usado para redirecionar ao histórico após o cancelamento
                </small>
            </div>
        </div>

        <!-- HIGH CONTRAST INFO BOX -->
        <div style="background: rgba(59, 130, 246, 0.15); border: 2px solid #3b82f6; padding: 20px; border-radius: var(--radius-md); margin: 25px 0;">
            <div style="color: #93c5fd; font-weight: 700; font-size: 1rem; margin-bottom: 12px;">
                ℹ️ Como obter os dados do serviço:
            </div>
            <ol style="margin: 0; padding-left: 24px; color: #bfdbfe; line-height: 1.8;">
                <li>Aceda ao histórico do animal através do menu</li>
                <li>Identifique o serviço que deseja cancelar</li>
                <li>Copie a data/hora e localidade exatamente como aparecem</li>
            </ol>
        </div>

        <div class="btn-group">
            <button type="submit"
                    class="btn-submit"
                    style="background: linear-gradient(135deg, #dc2626 0%, #991b1b 100%); border: 2px solid #dc2626; font-weight: 700; font-size: 1rem;"
                    onclick="return confirm('⚠️ Tem certeza que deseja CANCELAR este serviço?\n\nEsta ação NÃO pode ser desfeita!')">
                ❌ Confirmar Cancelamento
            </button>
            <button type="button"
                    class="btn-cancel"
                    onclick="history.back()"
                    style="background: transparent; border: 2px solid var(--border-color); color: var(--text-main); font-weight: 600;">
                🔙 Voltar Sem Cancelar
            </button>
        </div>
    </form>
</div>
</body>
</html>