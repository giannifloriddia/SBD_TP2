<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Gerente".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Exportar Histórico - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>💾 Exportar Histórico Clínico</h1>
        <p class="subtitle">Requisito 4.3 - Exportação em XML ou JSON</p>
    </div>

    <div class="info-box" style="margin-bottom: 30px;">
        💡 <strong>O que será exportado:</strong> Histórico clínico completo do animal incluindo todas as consultas,
        tratamentos, vacinas e exames realizados. O ficheiro será descarregado automaticamente no formato escolhido.
    </div>

    <form action="exportimport" method="get">
        <input type="hidden" name="action" value="export">

        <div class="section">
            <h3>🐾 Identificação do Animal</h3>

            <div class="form-group">
                <label for="idAnimal">ID do Animal: *</label>
                <input type="number"
                       id="idAnimal"
                       name="id"
                       required
                       min="1"
                       placeholder="Digite o ID do animal"
                       autofocus
                       style="font-size: 1rem; padding: 15px;">
                <small style="color: var(--text-muted);">O ID pode ser encontrado na listagem de animais</small>
            </div>
        </div>

        <div class="section">
            <h3>📄 Formato de Exportação</h3>

            <div class="form-group">
                <label style="display: block; margin-bottom: 15px; color: var(--text-main);">Escolha o formato de
                    ficheiro:</label>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 10px;">
                    <!-- Opção XML -->
                    <div class="format-option"
                         style="background: var(--bg-surface); border: 2px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; cursor: pointer; transition: all 0.3s ease; text-align: center;">
                        <input type="radio"
                               id="formatoXML"
                               name="formato"
                               value="xml"
                               checked
                               style="display: none;">
                        <label for="formatoXML" style="cursor: pointer; display: block;">
                            <span style="font-size: 3rem; display: block; margin-bottom: 10px;">📄</span>
                            <strong style="font-size: 1.1rem; color: var(--text-main); display: block; margin-bottom: 5px;">XML</strong>
                            <small style="color: var(--text-muted);">Extensible Markup Language</small>
                        </label>
                    </div>

                    <!-- Opção JSON -->
                    <div class="format-option"
                         style="background: var(--bg-surface); border: 2px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; cursor: pointer; transition: all 0.3s ease; text-align: center;">
                        <input type="radio"
                               id="formatoJSON"
                               name="formato"
                               value="json"
                               style="display: none;">
                        <label for="formatoJSON" style="cursor: pointer; display: block;">
                            <span style="font-size: 3rem; display: block; margin-bottom: 10px;">📜</span>
                            <strong style="font-size: 1.1rem; color: var(--text-main); display: block; margin-bottom: 5px;">JSON</strong>
                            <small style="color: var(--text-muted);">JavaScript Object Notation</small>
                        </label>
                    </div>
                </div>
            </div>
        </div>

        <!-- Info sobre formatos -->
        <div class="section">
            <h3>ℹ️ Sobre os Formatos</h3>
            <div style="background: var(--bg-input); padding: 15px; border-radius: var(--radius-md);">
                <ul style="margin: 0; padding-left: 20px; color: var(--text-muted);">
                    <li><strong>XML:</strong> Ideal para interoperabilidade com sistemas legados e padrões médicos</li>
                    <li><strong>JSON:</strong> Formato leve e moderno, ideal para APIs e aplicações web</li>
                </ul>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn-submit">⬇️ Exportar Histórico</button>
            <button type="button" class="btn-cancel" onclick="history.back()">← Voltar</button>
        </div>
    </form>
</div>

<script>
    // Highlight da opção selecionada
    document.querySelectorAll('.format-option').forEach(option => {
        option.addEventListener('click', function () {
            // Remove highlight de todos
            document.querySelectorAll('.format-option').forEach(opt => {
                opt.style.borderColor = 'var(--border-color)';
                opt.style.background = 'var(--bg-surface)';
            });

            // Adiciona highlight ao selecionado
            this.style.borderColor = 'var(--primary)';
            this.style.background = 'var(--bg-input)';

            // Marca o radio
            this.querySelector('input[type="radio"]').checked = true;
        });
    });

    // Highlight inicial
    document.querySelector('#formatoXML').parentElement.style.borderColor = 'var(--primary)';
    document.querySelector('#formatoXML').parentElement.style.background = 'var(--bg-input)';

    // Validação antes de submeter
    document.querySelector('form').addEventListener('submit', function (e) {
        const idAnimal = document.getElementById('idAnimal').value;

        if (!idAnimal || idAnimal < 1) {
            e.preventDefault();
            alert('⚠️ Por favor, digite um ID de animal válido!');
            return false;
        }
    });
</script>

<style>
    .format-option:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }
</style>
</body>
</html>
