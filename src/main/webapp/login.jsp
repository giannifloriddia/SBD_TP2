<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html><html>
<head><title>VetCare - Login</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="login-container"> <!-- Logo/Branding -->
    <div style="text-align: center; margin-bottom: 25px;">
        <div style="font-size: 60px; margin-bottom: 10px;">🏥</div>
        <h1 style="margin: 0; font-size: 2.5rem; background: linear-gradient(135deg, var(--primary) 0%, #34d399 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;">
            VetCare</h1>
        <p style="color: var(--text-muted); margin-top: 8px; font-size: 0.95rem;">Sistema de Gestão Veterinária</p>
    </div>
    <h3 style="text-align: center; color: var(--text-main); margin-bottom: 30px; font-size: 1.3rem;">🔐 Iniciar
        Sessão</h3>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error" style="margin-bottom: 20px;">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <form action="auth" method="post">
        <div class="form-group">
            <label for="username">👤 Utilizador:</label>
            <input type="text" id="username" name="username" required placeholder="Digite o seu nome de utilizador"
                   autofocus>
        </div>

        <div class="form-group">
            <label for="password">🔒 Password:</label>
            <input type="password" id="password" name="password" required placeholder="Digite a sua password">
        </div>

        <button type="submit" class="btn-login" style="width: 100%; margin-top: 10px; margin-bottom: 15px;">
            ✅ Entrar
        </button>

        <button type="button" class="btn-create" style="width: 100%;"
                onclick="window.location.href='criar_utilizador.jsp'">
            ➕ Criar Nova Conta
        </button>
    </form>

    <!-- Separador Visual -->
    <div style="margin: 30px 0; border-top: 1px solid var(--border-color); position: relative;">
        <span style="position: absolute; top: -12px; left: 50%; transform: translateX(-50%); background: var(--bg-surface); padding: 0 15px; color: var(--text-muted); font-size: 0.85rem; font-weight: 600;">CONTAS DE TESTE</span>
    </div>

    <!-- Credenciais de Teste Modernizadas -->
    <div style="background: var(--bg-input); border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; margin-top: 25px;">
        <div style="text-align: center; margin-bottom: 15px;">
            <span style="font-size: 24px;">🧪</span>
            <p style="color: var(--text-main); font-weight: 600; margin: 8px 0 5px 0;">Utilizadores de Teste</p>
            <p style="color: var(--text-muted); font-size: 0.85rem; margin: 0;">Para facilitar a avaliação do
                sistema</p>
        </div>

        <div style="display: grid; grid-template-columns: 1fr; gap: 10px; font-family: 'Courier New', monospace; font-size: 0.9rem;">
            <div style="background: var(--bg-surface); padding: 10px 15px; border-radius: var(--radius-sm); border-left: 3px solid #10b981;">
                <span style="color: var(--text-muted);">👩‍💼 Rececionista:</span>
                <strong style="color: var(--text-main); display: block; margin-top: 3px;">ana_recep</strong>
                <span style="color: var(--text-muted); font-size: 0.85rem;">Password: hash123</span>
            </div>

            <div style="background: var(--bg-surface); padding: 10px 15px; border-radius: var(--radius-sm); border-left: 3px solid #3b82f6;">
                <span style="color: var(--text-muted);">🩺 Veterinário:</span>
                <strong style="color: var(--text-main); display: block; margin-top: 3px;">dr_joao</strong>
                <span style="color: var(--text-muted); font-size: 0.85rem;">Password: hash123</span>
            </div>

            <div style="background: var(--bg-surface); padding: 10px 15px; border-radius: var(--radius-sm); border-left: 3px solid #f59e0b;">
                <span style="color: var(--text-muted);">👤 Cliente:</span>
                <strong style="color: var(--text-main); display: block; margin-top: 3px;">carlos_silva</strong>
                <span style="color: var(--text-muted); font-size: 0.85rem;">Password: hash123</span>
            </div>

            <div style="background: var(--bg-surface); padding: 10px 15px; border-radius: var(--radius-sm); border-left: 3px solid #8b5cf6;">
                <span style="color: var(--text-muted);">👔 Gerente:</span>
                <strong style="color: var(--text-main); display: block; margin-top: 3px;">admin_geral</strong>
                <span style="color: var(--text-muted); font-size: 0.85rem;">Password: hash123</span>
            </div>
        </div>
    </div>

    <!-- Footer Info -->
    <div style="text-align: center; margin-top: 25px; padding-top: 20px; border-top: 1px solid var(--border-color);">
        <p style="color: var(--text-muted); font-size: 0.8rem; margin: 0;">
            💡 <strong>Dica:</strong> Use as credenciais acima para testar diferentes funcionalidades
        </p>
    </div>
</div>
</body>
</html>