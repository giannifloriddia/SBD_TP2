<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User, model.Veterinario" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Veterinario veterinario = (Veterinario) request.getAttribute("veterinario");
    if (veterinario == null) {
        response.sendRedirect("veterinario?action=list");
        return;
    }

    String userType = loggedUser.getTipoUser();
    boolean isManager = "Gerente".equals(userType);
    boolean isVet = "Veterinario".equals(userType);

    boolean isOwnProfile = false;
    if (isVet) {
        // Check if viewing their own profile
        // Adjust this based on your User model structure
        try {
            int loggedVetLicense = Integer.parseInt(loggedUser.getUsername()); // or getId() or getNlicenca()
            isOwnProfile = (veterinario.getNlicenca() == loggedVetLicense);
        } catch (Exception e) {
            isOwnProfile = false;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Detalhes do Veterinário - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🩺 Detalhes do Veterinário</h1>
        <p class="subtitle">Informação completa do médico veterinário</p>
    </div>

    <div class="info-box"
         style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; margin-bottom: 25px; color: white;">
        <div style="display: flex; align-items: center; gap: 20px;">
            <div style="font-size: 4rem; background: rgba(255,255,255,0.2); padding: 20px; border-radius: 50%; width: 100px; height: 100px; display: flex; align-items: center; justify-content: center;">
                🩺
            </div>
            <div style="flex: 1;">
                <div style="font-size: 0.85rem; opacity: 0.9; margin-bottom: 5px; text-transform: uppercase; letter-spacing: 1px;">
                    Médico Veterinário
                </div>
                <div style="font-size: 1.8rem; font-weight: 700; margin-bottom: 8px;">
                    Dr. <%= veterinario.getNome() %>
                </div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <span style="background: rgba(255,255,255,0.3); padding: 5px 12px; border-radius: var(--radius-sm); font-size: 0.9rem;">
                        📜 CPV: <%= veterinario.getNlicenca() %>
                    </span>
                    <span style="background: rgba(16, 185, 129, 0.3); padding: 5px 12px; border-radius: var(--radius-sm); font-size: 0.9rem;">
                        ✅ Ativo
                    </span>
                </div>
            </div>
        </div>
    </div>

    <div class="section">
        <h3>📋 Informações Profissionais</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 20px;">

            <!-- License Card -->
            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); border-left: 4px solid #667eea;">
                <div style="display: flex; align-items: center; gap: 15px;">
                    <div style="font-size: 2.5rem; opacity: 0.8;">📜</div>
                    <div style="flex: 1;">
                        <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">
                            Número de Licença CPV
                        </div>
                        <div style="font-weight: 700; color: var(--text-main); font-size: 1.5rem; font-family: monospace;">
                            <%= veterinario.getNlicenca() %>
                        </div>
                    </div>
                </div>
            </div>

            <div style="background: var(--bg-surface); padding: 20px; border-radius: var(--radius-md); border-left: 4px solid #10b981;">
                <div style="display: flex; align-items: center; gap: 15px;">
                    <div style="font-size: 2.5rem; opacity: 0.8;">👨‍⚕️</div>
                    <div style="flex: 1;">
                        <div style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 5px;">
                            Nome Completo
                        </div>
                        <div style="font-weight: 700; color: var(--text-main); font-size: 1.3rem;">
                            Dr. <%= veterinario.getNome() %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="section">
        <h3>ℹ️ Sobre o Profissional</h3>
        <div class="info-box">
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">
                <div>
                    <div style="font-weight: 600; color: var(--text-main); margin-bottom: 10px;">🏥 Áreas de Atuação
                    </div>
                    <ul style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                        <li>Clínica Geral Veterinária</li>
                        <li>Consultas e Diagnósticos</li>
                        <li>Procedimentos Cirúrgicos</li>
                        <li>Acompanhamento de Saúde</li>
                    </ul>
                </div>

                <div>
                    <div style="font-weight: 600; color: var(--text-main); margin-bottom: 10px;">📊 Estatísticas</div>
                    <div style="color: var(--text-muted); line-height: 1.8;">
                        <div>• Histórico de agendamentos</div>
                        <div>• Consultas realizadas</div>
                        <div>• Animais atendidos</div>
                        <div>• Procedimentos efetuados</div>
                    </div>
                </div>

                <div>
                    <div style="font-weight: 600; color: var(--text-main); margin-bottom: 10px;">🎓 Credenciais</div>
                    <div style="color: var(--text-muted); line-height: 1.8;">
                        <div>• Inscrito na Ordem dos Médicos Veterinários</div>
                        <div>• Licença válida e ativa</div>
                        <div>• Autorizado para exercer</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="section">
        <h3>⚡ Ações Rápidas</h3>

        <% if (isManager) { %>
        <div style="display: grid; grid-template-columns: 1fr; gap: 15px; max-width: 400px;">
            <a href="editar_veterinario.jsp?licenca=<%= veterinario.getNlicenca() %>"
               style="background: #f59e0b; color: white; padding: 20px; border-radius: var(--radius-md); text-decoration: none; text-align: center; transition: all 0.2s ease; display: block;">
                <div style="font-size: 2rem; margin-bottom: 10px;">✏️</div>
                <div style="font-weight: 600; font-size: 1rem;">Editar Dados</div>
                <div style="font-size: 0.85rem; opacity: 0.9; margin-top: 5px;">Atualizar informações (Req. 4.1)</div>
            </a>
        </div>

        <div style="background: rgba(59, 130, 246, 0.15); border: 2px solid #3b82f6; padding: 15px; border-radius: var(--radius-md); margin-top: 20px;">
            <div style="display: flex; align-items: start; gap: 10px;">
                <div style="font-size: 1.3rem;">ℹ️</div>
                <div style="color: #93c5fd; line-height: 1.6;">
                    <strong>Acesso de Gerente:</strong><br>
                    <span style="color: #bfdbfe;">
                            Pode editar dados do veterinário conforme requisito 4.1.<br>
                            Os agendamentos são geridos pelos próprios veterinários.
                        </span>
                </div>
            </div>
        </div>

        <% } else if (isVet && isOwnProfile) { %>
        <div style="display: grid; grid-template-columns: 1fr; gap: 15px; max-width: 400px;">
            <a href="servico?action=listVet&vet=<%= veterinario.getNlicenca() %>"
               style="background: var(--primary); color: white; padding: 20px; border-radius: var(--radius-md); text-decoration: none; text-align: center; transition: all 0.2s ease; display: block;">
                <div style="font-size: 2rem; margin-bottom: 10px;">📋</div>
                <div style="font-weight: 600; font-size: 1rem;">Meus Agendamentos</div>
                <div style="font-size: 0.85rem; opacity: 0.9; margin-top: 5px;">Consultas e procedimentos</div>
            </a>
        </div>

        <% } else if (isVet && !isOwnProfile) { %>
        <div style="background: rgba(156, 163, 175, 0.15); border: 2px solid #9ca3af; padding: 20px; border-radius: var(--radius-md); text-align: center; max-width: 400px;">
            <div style="font-size: 2rem; margin-bottom: 10px; opacity: 0.5;">🔒</div>
            <div style="font-weight: 600; color: var(--text-muted); margin-bottom: 5px;">Perfil de Colega</div>
            <div style="font-size: 0.85rem; color: var(--text-muted);">
                Apenas pode visualizar seus próprios agendamentos
            </div>
        </div>

        <% } else { %>
        <div style="background: rgba(239, 68, 68, 0.15); border: 2px solid #ef4444; padding: 20px; border-radius: var(--radius-md); text-align: center; max-width: 400px;">
            <div style="font-size: 2rem; margin-bottom: 10px;">⛔</div>
            <div style="font-weight: 600; color: #fca5a5; margin-bottom: 5px;">Acesso Restrito</div>
            <div style="font-size: 0.85rem; color: #fecaca;">
                Não tem permissão para aceder esta página
            </div>
        </div>
        <% } %>
    </div>

    <div class="btn-group" style="margin-top: 30px;">
        <button type="button" class="btn-back" onclick="history.back()">
            ← Voltar
        </button>
    </div>
</div>

<style>
    a[href*="editar_veterinario"]:hover,
    a[href*="servico"]:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
    }
</style>
</body>
</html>
