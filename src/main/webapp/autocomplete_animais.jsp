<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"Veterinario".equals(loggedUser.getTipoUser())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Pesquisar Animais - VetCare</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🔍 Pesquisa Inteligente de Animais</h1>
        <p class="subtitle">Autocomplete por nome do tutor - Requisito 2.1</p>
    </div>

    <div class="info-box" style="margin-bottom: 25px;">
        💡 <strong>Como usar:</strong> Digite parte do nome do tutor (ex: "Silva", "João") para encontrar todos os seus
        animais. A pesquisa é instantânea e inteligente!
    </div>

    <div class="section">
        <h3>📝 Campo de Pesquisa</h3>
        <div class="autocomplete-container">
            <input type="text"
                   id="nomeTutor"
                   placeholder="🔎 Digite o nome do tutor para pesquisar..."
                   autocomplete="off"
                   autofocus
                   style="font-size: 1rem; padding: 15px;">
            <div id="autocompleteResults" class="autocomplete-results"></div>
        </div>
        <small style="color: var(--text-muted); display: block; margin-top: 10px;">
            💡 Navegação: Use ↑↓ para navegar, Enter para selecionar, Esc para fechar
        </small>
    </div>

    <div class="btn-group" style="margin-top: 30px;">
        <button type="button" class="btn-back" onclick="window.location.href='dashboard_vet.jsp'">
            ← Voltar ao Dashboard
        </button>
    </div>
</div>

<script>
    const input = document.getElementById('nomeTutor');
    const resultsContainer = document.getElementById('autocompleteResults');
    let debounceTimer;

    input.addEventListener('input', function () {
        const query = this.value.trim();

        // Limpar o timer anterior
        clearTimeout(debounceTimer);

        // Se o campo estiver vazio, esconder resultados
        if (query.length < 2) {
            resultsContainer.classList.remove('show');
            return;
        }

        // Mostrar loading
        resultsContainer.innerHTML = '<div class="loading">🔄 A pesquisar...</div>';
        resultsContainer.classList.add('show');

        // Debounce - esperar 300ms antes de fazer a requisição
        debounceTimer = setTimeout(() => {
            fetch('animal?action=autocomplete&nome=' + encodeURIComponent(query))
                .then(response => response.json())
                .then(data => {
                    if (data.length === 0) {
                        resultsContainer.innerHTML = '<div class="no-results">❌ Nenhum animal encontrado para "' + escapeHtml(query) + '"</div>';
                    } else {
                        let html = '<div style="padding: 10px; background: var(--bg-input); border-bottom: 1px solid var(--border-color); font-weight: 600; color: var(--primary);">';
                        html += '✅ Encontrados ' + data.length + ' resultado(s)';
                        html += '</div>';

                        data.forEach(animal => {
                            html += '<div class="autocomplete-item" onclick="verAnimal(' + animal.idAnimal + ')">';
                            html += '<div class="animal-name">🐾 ' + escapeHtml(animal.nome) + '</div>';
                            html += '<div class="animal-info-text">';
                            html += '<span>' + escapeHtml(animal.raca) + ' (' + escapeHtml(animal.especie) + ')</span>';
                            html += ' • Tutor: <span class="tutor-name">' + escapeHtml(animal.nomeTutor) + '</span>';
                            html += '</div>';
                            html += '</div>';
                        });
                        resultsContainer.innerHTML = html;
                    }
                    resultsContainer.classList.add('show');
                })
                .catch(error => {
                    console.error('Erro:', error);
                    resultsContainer.innerHTML = '<div class="no-results">⚠️ Erro ao pesquisar. Tente novamente.</div>';
                });
        }, 300);
    });

    // Função para ver detalhes do animal
    function verAnimal(idAnimal) {
        window.location.href = 'animal?action=view&id=' + idAnimal;
    }

    // Função para escapar HTML
    function escapeHtml(text) {
        if (!text) return '';
        const div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }

    // Fechar resultados ao clicar fora
    document.addEventListener('click', function (e) {
        if (!e.target.closest('.autocomplete-container')) {
            resultsContainer.classList.remove('show');
        }
    });

    // Navegação por teclado
    input.addEventListener('keydown', function (e) {
        const items = resultsContainer.querySelectorAll('.autocomplete-item');
        const activeItem = resultsContainer.querySelector('.autocomplete-item.active');
        let currentIndex = -1;

        if (activeItem) {
            currentIndex = Array.from(items).indexOf(activeItem);
        }

        if (e.key === 'ArrowDown') {
            e.preventDefault();
            if (items.length > 0) {
                if (activeItem) activeItem.classList.remove('active');
                const nextIndex = (currentIndex + 1) % items.length;
                items[nextIndex].classList.add('active');
                items[nextIndex].scrollIntoView({block: 'nearest'});
            }
        } else if (e.key === 'ArrowUp') {
            e.preventDefault();
            if (items.length > 0) {
                if (activeItem) activeItem.classList.remove('active');
                const prevIndex = currentIndex <= 0 ? items.length - 1 : currentIndex - 1;
                items[prevIndex].classList.add('active');
                items[prevIndex].scrollIntoView({block: 'nearest'});
            }
        } else if (e.key === 'Enter') {
            e.preventDefault();
            if (activeItem) {
                activeItem.click();
            }
        } else if (e.key === 'Escape') {
            resultsContainer.classList.remove('show');
        }
    });
</script>

<style>
    /* Estilos específicos para autocomplete */
    .autocomplete-container {
        position: relative;
        margin: 15px 0;
    }

    .autocomplete-container input {
        width: 100%;
        transition: all 0.3s ease;
    }

    .autocomplete-container input:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    .autocomplete-results {
        position: absolute;
        top: 100%;
        left: 0;
        right: 0;
        margin-top: 5px;
        background: var(--bg-surface);
        border: 1px solid var(--border-color);
        border-radius: var(--radius-md);
        max-height: 400px;
        overflow-y: auto;
        display: none;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        z-index: 1000;
    }

    .autocomplete-results.show {
        display: block;
    }

    .autocomplete-item {
        padding: 15px;
        cursor: pointer;
        border-bottom: 1px solid var(--border-color);
        transition: background-color 0.2s ease;
    }

    .autocomplete-item:last-child {
        border-bottom: none;
    }

    .autocomplete-item:hover,
    .autocomplete-item.active {
        background: var(--bg-input);
    }

    .animal-name {
        font-weight: 600;
        color: var(--text-main);
        margin-bottom: 5px;
        font-size: 1rem;
    }

    .animal-info-text {
        font-size: 0.9rem;
        color: var(--text-muted);
    }

    .tutor-name {
        color: var(--primary);
        font-weight: 600;
    }

    .loading,
    .no-results {
        padding: 20px;
        text-align: center;
        color: var(--text-muted);
    }

    .autocomplete-results::-webkit-scrollbar {
        width: 8px;
    }

    .autocomplete-results::-webkit-scrollbar-track {
        background: var(--bg-surface-hover);
    }

    .autocomplete-results::-webkit-scrollbar-thumb {
        background: var(--primary);
        border-radius: 4px;
    }
</style>
</body>
</html>
