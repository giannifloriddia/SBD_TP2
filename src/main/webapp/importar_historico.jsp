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
    <title>Importar Histórico - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>⬆️ Importar Histórico Clínico</h1>
        <p class="subtitle">Requisito 4.4 - Importação de dados XML ou JSON</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">
        <strong>❌ Erro:</strong> <%= request.getAttribute("errorMessage") %>
    </div>
    <% } %>

    <% if (request.getAttribute("successMessage") != null) { %>
    <div class="success"
         style="background: #d1fae5; border-left: 4px solid #10b981; padding: 15px; border-radius: var(--radius-md); margin-bottom: 20px; color: #065f46;">
        <strong>✅ Sucesso:</strong> <%= request.getAttribute("successMessage") %>
    </div>
    <% } %>

    <div class="info-box" style="margin-bottom: 30px;">
        💡 <strong>Formatos aceites:</strong> Ficheiros XML (.xml) ou JSON (.json) exportados previamente pelo sistema
        VetCare com histórico clínico.
    </div>

    <form action="exportimport" method="post" enctype="multipart/form-data">
        <input type="hidden" name="action" value="import">

        <div class="section">
            <h3>📁 Selecionar Ficheiro</h3>

            <div class="upload-area"
                 style="background: var(--bg-surface); border: 2px dashed var(--border-color); border-radius: var(--radius-md); padding: 40px; text-align: center; cursor: pointer; transition: all 0.3s ease;">
                <input type="file"
                       id="file"
                       name="file"
                       accept=".xml,.json"
                       required
                       onchange="updateFileName(this)"
                       style="display: none;">

                <label for="file" style="cursor: pointer; display: block;">
                    <div style="font-size: 4rem; margin-bottom: 15px;">📂</div>
                    <div style="font-size: 1.1rem; color: var(--text-main); margin-bottom: 10px;">
                        <strong>Clique para selecionar ficheiro</strong>
                    </div>
                    <div style="font-size: 0.9rem; color: var(--text-muted);">
                        ou arraste o ficheiro para aqui
                    </div>
                    <div style="margin-top: 15px; padding: 10px; background: var(--bg-input); border-radius: var(--radius-sm); display: inline-block;">
                        <span style="color: var(--text-muted); font-size: 0.85rem;">Formatos: .xml, .json</span>
                    </div>
                </label>

                <div id="fileName"
                     class="file-name"
                     style="display: none; margin-top: 20px; padding: 15px; background: var(--bg-input); border-radius: var(--radius-md); border-left: 3px solid var(--primary);"></div>
            </div>
        </div>

        <!-- Info sobre o processo -->
        <div class="section">
            <h3>ℹ️ Como Funciona</h3>
            <div style="background: var(--bg-input); padding: 20px; border-radius: var(--radius-md);">
                <ol style="margin: 0; padding-left: 20px; color: var(--text-muted); line-height: 1.8;">
                    <li><strong>Selecione o ficheiro:</strong> Clique na área acima e escolha o ficheiro XML ou JSON
                    </li>
                    <li><strong>Validação:</strong> O sistema verificará se o formato é válido</li>
                    <li><strong>Importação:</strong> Os dados serão importados para o sistema</li>
                    <li><strong>Confirmação:</strong> Receberá uma mensagem de sucesso ou erro</li>
                </ol>
            </div>
        </div>

        <div class="btn-group">
            <button type="submit"
                    id="submitBtn"
                    class="btn-submit"
                    disabled
                    style="opacity: 0.5; cursor: not-allowed;">
                ⬆️ Importar Ficheiro
            </button>
            <button type="button" class="btn-cancel" onclick="history.back()">← Voltar</button>
        </div>
    </form>
</div>

<script>
    function updateFileName(input) {
        const fileNameDiv = document.getElementById('fileName');
        const submitBtn = document.getElementById('submitBtn');
        const uploadArea = document.querySelector('.upload-area');

        if (input.files && input.files[0]) {
            const file = input.files[0];
            const fileSize = (file.size / 1024).toFixed(2); // KB

            fileNameDiv.innerHTML = `
                <div style="display: flex; align-items: center; justify-content: center; gap: 10px;">
                    <span style="font-size: 2rem;">📄</span>
                    <div style="text-align: left;">
                        <div style="font-weight: 600; color: var(--text-main);">${file.name}</div>
                        <div style="font-size: 0.85rem; color: var(--text-muted);">Tamanho: ${fileSize} KB</div>
                    </div>
                    <span style="color: var(--primary); font-size: 1.5rem;">✓</span>
                </div>
            `;
            fileNameDiv.style.display = 'block';
            submitBtn.disabled = false;
            submitBtn.style.opacity = '1';
            submitBtn.style.cursor = 'pointer';
            uploadArea.style.borderColor = 'var(--primary)';
            uploadArea.style.background = 'var(--bg-input)';
        } else {
            fileNameDiv.style.display = 'none';
            submitBtn.disabled = true;
            submitBtn.style.opacity = '0.5';
            submitBtn.style.cursor = 'not-allowed';
            uploadArea.style.borderColor = 'var(--border-color)';
            uploadArea.style.background = 'var(--bg-surface)';
        }
    }

    // Drag and drop
    const uploadArea = document.querySelector('.upload-area');

    uploadArea.addEventListener('dragover', function (e) {
        e.preventDefault();
        this.style.borderColor = 'var(--primary)';
        this.style.background = 'var(--bg-input)';
    });

    uploadArea.addEventListener('dragleave', function (e) {
        e.preventDefault();
        this.style.borderColor = 'var(--border-color)';
        this.style.background = 'var(--bg-surface)';
    });

    uploadArea.addEventListener('drop', function (e) {
        e.preventDefault();
        const fileInput = document.getElementById('file');
        fileInput.files = e.dataTransfer.files;
        updateFileName(fileInput);
    });
</script>

<style>
    .upload-area:hover {
        border-color: var(--primary);
        background: var(--bg-input);
    }
</style>
</body>
</html>
