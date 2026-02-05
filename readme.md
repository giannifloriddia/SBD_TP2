## Falta Fazer

## Menos importante
- [ ]  botões de voltar devem voltar à ultima página sem ser as de edições
## Feito
- [x]  Tabela serviço marcações, usar estados para diferenciar a disponibilidade do horario.
   - +1 segundo na chave primaria dataHora, caso consulta seja rejeitada/cancelada para ganharmos aquele horario de volta.
- [x]  Verificar requisitos do primeiro trabalho (e segundo já agora)
- [x]  Árvore Genealógica → Ver melhor
- [x]  Autocomplete do veterinário por fazer
- [x]  Talvez devessem aparecer combo boxes em tudo o que é para selecionar IDs para que seja mais simples:
- [x]  Gerente deve poder criar e fazer todas as opções do enunciado para CADA clínica
- [x]  avaliar consultas
- [x]  Utilizador poder rejeitar consultas
- [x]  No dashboard do gerente, atualmente não se vê horários, mesmo estando na base de dados, provavelmente porque não está selecionada a clínica
- [x] Interface de realizar consulta no dashboard do veterinário precisa de alterar de acordo com a base de dados
- [x]  Só se deve poder agendar DENTRO do horário dos dias úteis
- [x]  Cliente só pode agendar consultas
- [x]  Lista de chamadas dos veterinários aparecem vazias
- [x]  No dashboard do cliente, para ver os seus animais e históricos, ir a tabela ficha e ver todos os animais com o nifCliente igual ao do atual
- [x]  Falta cliente ser empresa
- [x]  Para o histórico de cada animal, utilizar a view já feita
- [x]  criar contas (somente se já existirem os nifs registados)
- [x]  Resolver as fotografias dos animais, devem estar em resources/animal_images e o caminho deve ligar aí
- [x]  Time format devem ser enviados como yyyy-mm-dd hh:mm:ss[.fffffffff]
- [x]  No agendar serviço, pomos data hora e logo de seguida dia, isto é redundante, dia deve ser calculado através da data hora e não deve ser mostrado no formulário
- [X]  **CRÍTICO:** Todos os serviços não estão a ser guardados na base de dados como é devido! Todos os serviços devem ser guardados como um serviço (correto já está implementado), porém devem ser obrigatoriamente guardados como um sub-serviço também, a sugestão seria ter uma combo-box com os tipos de serviços existentes (nomes das tabelas físicas) e guardar esse nome como a descrição do serviço (ex: exame físico). Assim que seja selecionada a combo-box, devem aparecer as outras opções para salvar nessa tabela (ex: seleciona-se exame físico e aparecem as opções para salvar temperatura, Frequência Respiratória, etc. de acordo com essa base de dados).
