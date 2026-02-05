<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Avaliar Serviço - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>⭐ Avaliar Serviço</h1>
        <p class="subtitle">A sua opinião é importante para melhorar o nosso atendimento</p>
    </div>

    <div class="info-box" style="margin-bottom: 25px;">
        📅 <strong>Serviço realizado em:</strong> <%= request.getAttribute("dataHora") %>
    </div>

    <form action="servico" method="post">
        <input type="hidden" name="action" value="avaliar">
        <input type="hidden" name="idAnimal" value="<%= request.getAttribute("idAnimal") %>">
        <input type="hidden" name="dataHora" value="<%= request.getAttribute("dataHora") %>">

        <div class="section">
            <h3>📊 A Sua Classificação</h3>

            <div class="form-group">
                <label for="avaliacao">Como foi a sua experiência? *</label>
                <select id="avaliacao" name="comentario" required style="font-size: 1rem;">
                    <option value="">-- Escolha uma classificação --</option>
                    <option value="adorei">⭐⭐⭐⭐⭐ Excelente - Adorei!</option>
                    <option value="gostei">⭐⭐⭐⭐ Muito Bom - Gostei</option>
                    <option value="não vou voltar">⭐ Insatisfatório - Não Vou Voltar</option>
                </select>
            </div>

            <div style="background: var(--bg-input); padding: 15px; border-radius: var(--radius-md); margin-top: 15px;">
                <p style="color: var(--text-muted); font-size: 0.9rem; margin: 0;">
                    💬 <strong>Nota:</strong> A sua avaliação será registada e ajudará a melhorar a qualidade dos nossos
                    serviços.
                </p>
            </div>
        </div>

        <div class="btn-group" style="margin-top: 30px;">
            <button type="submit" class="btn-submit">✅ Submeter Avaliação</button>
            <button type="button" class="btn-cancel" onclick="history.back()">❌ Cancelar</button>
        </div>
    </form>
</div>

<script>
    // Confirmação visual ao selecionar avaliação
    document.getElementById('avaliacao').addEventListener('change', function () {
        const select = this;
        const selectedText = select.options[select.selectedIndex].text;

        if (select.value) {
            select.style.borderColor = 'var(--primary)';
            select.style.background = 'var(--bg-surface)';
        }
    });

    // Confirmação antes de submeter
    document.querySelector('form').addEventListener('submit', function (e) {
        const avaliacao = document.getElementById('avaliacao').value;
        if (!avaliacao) {
            e.preventDefault();
            alert('⚠️ Por favor, selecione uma classificação antes de submeter.');
            return;
        }

        const confirmMessage = 'Confirma a submissão da avaliação: "' +
            document.getElementById('avaliacao').options[document.getElementById('avaliacao').selectedIndex].text + '"?';

        if (!confirm(confirmMessage)) {
            e.preventDefault();
        }
    });
</script>

<style>
    /* Estilos específicos para página de avaliação */
    select#avaliacao {
        padding: 15px;
        font-size: 1rem;
    }

    select#avaliacao option {
        padding: 10px;
    }
</style>
</body>
</html>
