-- 1. CLINICA (Tabela independente)
INSERT INTO clinica (localidade, arteria, numero, andar, codPostal, coordenadasGeo)
VALUES ('Lisboa-Centro', 'Av. da Liberdade', '100', '1', '1250-144', '38.7223,-9.1393'),
       ('Porto-Baixa', 'Rua de Santa Catarina', '25', 'R/C', '4000-442', '41.1496,-8.6110'),
       ('Coimbra-Alta', 'Rua da Sofia', '12', NULL, '3000-389', '40.2110,-8.4292'),
       ('Faro-Marina', 'Av. da República', '5', 'Loja', '8000-078', '37.0194,-7.9304');

-- 2. HORARIO (Depende de Clinica)
-- APENAS horários mínimos para os serviços básicos do DML
-- Os horários completos de 2026 são gerados pelo procedimento em correr_no_final.sql
INSERT INTO horario (dataVigor, horaInicial, horaFinal, localidadeClinica)
VALUES ('2026-01-10', '09:00:00', '18:00:00', 'Lisboa-Centro'),
       ('2026-01-10', '09:00:00', '18:00:00', 'Porto-Baixa'),
       ('2026-01-10', '10:00:00', '19:00:00', 'Coimbra-Alta');

-- 3. UTILIZADOR (Independente)
-- IDs: 1-Admin, 2-Vet1, 3-Vet2, 4-Rec1, 5-Cli1, 6-Cli2, 7-Cli3
INSERT INTO utilizador (username, password, tipoUser)
VALUES ('admin_geral', 'hash123', 'Gerente'),
       ('dr_joao', 'hash123', 'Veterinario'),
       ('dra_maria', 'hash123', 'Veterinario'),
       ('ana_recep', 'hash123', 'Rececionista'),
       ('carlos_silva', 'hash123', 'Cliente'),
       ('sofia_martins', 'hash123', 'Cliente'),
       ('empresa_pets', 'hash123', 'Cliente');

-- 4. GERENTE (Depende de Utilizador)
INSERT INTO gerente (nome, idUtilizador)
VALUES ('António Diretor', 1);

-- 5. VETERINARIO (Depende de Utilizador)
INSERT INTO veterinario (nlicenca, nome, idUtilizador)
VALUES (1001, 'João Santos', 2),
       (1002, 'Maria Ferreira', 3);

-- 6. CLIENTE (Depende de Utilizador)
INSERT INTO cliente (nif, nomeCompleto, prefLinguCult, distrito, freguesia, concelho, moradaCompleta, idUtilizador)
VALUES ('123456789', 'Carlos Silva', 'PT', 'Lisboa', 'Benfica', 'Lisboa', 'Rua A, nº 1', 5),
       ('987654321', 'Sofia Martins', 'PT', 'Porto', 'Cedofeita', 'Porto', 'Rua B, nº 2', 6),
       ('500100200', 'Pets & Co Lda', 'PT', 'Coimbra', 'Sé', 'Coimbra', 'Largo C, nº 3', 7),
       ('111222333', 'João Sem Login', 'EN', 'Faro', 'Sé', 'Faro', 'Rua D, nº 4', NULL),

-- TUTORES PARA DADOS GENEALÓGICOS
       ('200000001', 'Maria Silva', 'PT', 'Lisboa', 'Santa Maria Maior', 'Lisboa', 'Rua das Flores, 123', NULL),
       ('200000002', 'João Santos', 'PT', 'Porto', 'Santo Ildefonso', 'Porto', 'Av. da Liberdade, 456', NULL),
       ('200000003', 'Ana Costa', 'PT', 'Coimbra', 'Sé Nova', 'Coimbra', 'Praça da República, 789', NULL);


-- 7. CONTACTOS (Depende de Cliente)
INSERT INTO contactos (clienteNIF, contacto)
VALUES ('123456789', '910000001'),
       ('123456789', 'carlos@email.com'),
       ('987654321', '920000002'),
       ('500100200', '239000000'),

-- CONTACTOS DOS TUTORES GENEALÓGICOS
       ('200000001', 'maria.silva@email.pt'),
       ('200000001', '912345678'),
       ('200000002', 'joao.santos@email.pt'),
       ('200000002', '913456789'),
       ('200000003', 'ana.costa@email.pt'),
       ('200000003', '914567890');


-- 8. EMPRESA (Depende de Cliente)
INSERT INTO empresa (nif, capitalSocial)
VALUES ('500100200', 50000.00);

-- 9. ESPECIE (Independente)
INSERT INTO especie (nomeCientifico, nomeComum, regimeAlimentar, vocalizacao)
VALUES ('Canis lupus familiaris', 'Cão', 'Omnívoro', 'Ladrar'),
       ('Felis catus', 'Gato', 'Carnívoro', 'Miar'),
       ('Oryctolagus cuniculus', 'Coelho', 'Herbívoro', 'Guinchar'),
       ('Psittaciformes', 'Papagaio', 'Granívoro/Frugívoro', 'Falar/Gritar');

-- 10. PADROES_ATIVIDADE (Depende de Especie)
INSERT INTO padroes_atividade (nomeCientifico, padraoAtividade)
VALUES ('Canis lupus familiaris', 'diurno'),
       ('Felis catus', 'crepuscular'),
       ('Felis catus', 'noturno'),
       ('Oryctolagus cuniculus', 'crepuscular');

-- 11. RACA (Depende de Especie)
INSERT INTO raca (nomeRaca, pesoAdulto, expectativaVida, comprimentoAdulto, porte, nomeCientificoEspecie)
VALUES ('Labrador', 30.00, 12, '60cm', 'Grande', 'Canis lupus familiaris'), -- JÁ EXISTE
       ('Persa', 5.00, 15, '30cm', 'Médio', 'Felis catus'),                 -- JÁ EXISTE
       ('Siamês', 4.00, 16, '30cm', 'Médio', 'Felis catus'),                -- JÁ EXISTE
       ('Anão Holandês', 1.50, 8, '20cm', 'Pequeno', 'Oryctolagus cuniculus'),

-- DADOS GENEALÓGICOS: Raças adicionais
       ('Labrador Retriever', 30.00, 12, '55-62 cm', 'Grande', 'Canis lupus familiaris'),
       ('Golden Retriever', 32.00, 11, '51-61 cm', 'Grande', 'Canis lupus familiaris'),
       ('Pastor Alemão', 35.00, 10, '55-65 cm', 'Grande', 'Canis lupus familiaris'),
       ('Maine Coon', 7.00, 13, '25-40 cm', 'Grande', 'Felis catus');


-- 12. CUIDADOS_ESPECIFICOS (Depende de Raca)
INSERT INTO cuidados_especificos (nomeRaca, nomeCientificoEspecie, cuidado)
VALUES ('Persa', 'Felis catus', 'Escovagem diária'),
       ('Persa', 'Felis catus', 'Limpeza olhos'),
       ('Labrador', 'Canis lupus familiaris', 'Exercicio intenso');

-- 13. PREDISPGENETICAS (Depende de Raca)
INSERT INTO predispgeneticas (nomeRaca, nomeCientificoEspecie, predisposicao)
VALUES ('Labrador', 'Canis lupus familiaris', 'Displasia da anca'),
       ('Persa', 'Felis catus', 'Doença Renal Poliquística'),
       ('Siamês', 'Felis catus', 'Estrabismo');

-- 14. RECECIONISTA (Depende de Utilizador)
INSERT INTO rececionista (nome, idUtilizador, localidadeClinica)
VALUES ('Ana Costa', 4, 'Lisboa-Centro');

-- 15. FICHA (Depende de Cliente e Raca)
INSERT INTO ficha (idAnimal, nTransponder, nome, estadoReprodutivo, dataNascimento, sexo, fotografia, peso, raca,
                   especie, nifCliente)
VALUES
(1, '900111222333', 'Rex', 'Inteiro', '2020-05-20', 'M', 'labrador.jpg', 28, 'Labrador', 'Canis lupus familiaris',
 '123456789'),
(2, '900444555666', 'Mimi', 'Esterilizado', '2019-03-10', 'F', 'persa.jpg', 4, 'Persa', 'Felis catus', '987654321'),
(3, '900777888999', 'Bugs', 'Inteiro', '2022-01-01', 'M', 'coelho_holandes.webp', 1, 'Anão Holandês',
 'Oryctolagus cuniculus', '123456789'),
(4, NULL, 'Luna', 'Esterilizado', '2021-06-15', 'F', 'siames.webp', 3, 'Siamês', 'Felis catus', '111222333'),

-- FAMÍLIA LABRADOR RETRIEVER (IDs 5-13) - 4 GERAÇÕES
-- Geração 0 (Bisavós)
(5, NULL, 'Max', 'Castrado', '2014-03-15', 'M', NULL, 32, 'Labrador Retriever', 'Canis lupus familiaris', '200000001'),
(6, NULL, 'Luna Lab', 'Esterilizada', '2014-05-20', 'F', NULL, 28, 'Labrador Retriever', 'Canis lupus familiaris',
 '200000001'),

-- Geração 1 (Avós)
(7, NULL, 'Rex Lab', 'Castrado', '2017-08-10', 'M', NULL, 30, 'Labrador Retriever', 'Canis lupus familiaris',
 '200000002'),
(8, NULL, 'Bella', 'Esterilizada', '2017-09-05', 'F', NULL, 27, 'Labrador Retriever', 'Canis lupus familiaris',
 '200000002'),

-- Geração 2 (Pais)
(9, NULL, 'Thor', 'Inteiro', '2020-04-12', 'M', NULL, 31, 'Labrador Retriever', 'Canis lupus familiaris', '200000003'),
(10, NULL, 'Mia', 'Inteira', '2020-06-18', 'F', NULL, 26, 'Labrador Retriever', 'Canis lupus familiaris', '200000003'),

-- Geração 3 (Filhos)
(11, NULL, 'Zeus', 'Inteiro', '2024-02-14', 'M', NULL, 15, 'Labrador Retriever', 'Canis lupus familiaris', '200000001'),
(12, NULL, 'Athena', 'Inteira', '2024-02-14', 'F', NULL, 14, 'Labrador Retriever', 'Canis lupus familiaris',
 '200000001'),
(13, NULL, 'Apollo', 'Inteiro', '2024-02-14', 'M', NULL, 14, 'Labrador Retriever', 'Canis lupus familiaris',
 '200000001'),

-- FAMÍLIA GOLDEN RETRIEVER (IDs 14-19) - 3 GERAÇÕES
-- Geração 0 (Avós)
(14, NULL, 'Duke', 'Castrado', '2016-01-10', 'M', NULL, 34, 'Golden Retriever', 'Canis lupus familiaris', '200000002'),
(15, NULL, 'Daisy', 'Esterilizada', '2016-03-22', 'F', NULL, 29, 'Golden Retriever', 'Canis lupus familiaris',
 '200000002'),

-- Geração 1 (Pais)
(16, NULL, 'Charlie', 'Inteiro', '2019-07-15', 'M', NULL, 32, 'Golden Retriever', 'Canis lupus familiaris',
 '200000003'),
(17, NULL, 'Lola', 'Inteira', '2019-08-20', 'F', NULL, 28, 'Golden Retriever', 'Canis lupus familiaris', '200000003'),

-- Geração 2 (Filhos)
(18, NULL, 'Cooper', 'Inteiro', '2023-05-10', 'M', NULL, 18, 'Golden Retriever', 'Canis lupus familiaris', '200000001'),
(19, NULL, 'Lucy', 'Inteira', '2023-05-10', 'F', NULL, 17, 'Golden Retriever', 'Canis lupus familiaris', '200000001'),

-- FAMÍLIA PERSA (IDs 20-27) - 4 GERAÇÕES
-- Geração 0 (Bisavós)
(20, NULL, 'Simba', 'Castrado', '2015-06-01', 'M', NULL, 5, 'Persa', 'Felis catus', '200000001'),
(21, NULL, 'Nala', 'Esterilizada', '2015-07-15', 'F', NULL, 4, 'Persa', 'Felis catus', '200000001'),

-- Geração 1 (Avós)
(22, NULL, 'Mufasa', 'Castrado', '2018-04-10', 'M', NULL, 5, 'Persa', 'Felis catus', '200000002'),
(23, NULL, 'Sarabi', 'Esterilizada', '2018-05-20', 'F', NULL, 4, 'Persa', 'Felis catus', '200000002'),

-- Geração 2 (Pais)
(24, NULL, 'Kovu', 'Inteiro', '2021-09-05', 'M', NULL, 5, 'Persa', 'Felis catus', '200000003'),
(25, NULL, 'Kiara', 'Inteira', '2021-10-12', 'F', NULL, 4, 'Persa', 'Felis catus', '200000003'),

-- Geração 3 (Filhos)
(26, NULL, 'Zazu', 'Inteiro', '2024-08-01', 'M', NULL, 2, 'Persa', 'Felis catus', '200000001'),
(27, NULL, 'Timon', 'Inteiro', '2024-08-01', 'M', NULL, 2, 'Persa', 'Felis catus', '200000001'),

-- PASTOR ALEMÃO (IDs 28-29) - Caso especial (só pai conhecido)
(28, NULL, 'Rocky', 'Inteiro', '2022-11-20', 'M', NULL, 25, 'Pastor Alemão', 'Canis lupus familiaris', '200000002'),
(29, NULL, 'Sasha', 'Inteira', '2025-03-15', 'F', NULL, 8, 'Pastor Alemão', 'Canis lupus familiaris', '200000002'),

-- ÓRFÃOS (IDs 30-31) - Sem filiação registada
(30, NULL, 'Bolt', 'Inteiro', '2023-12-01', 'M', NULL, 22, 'Pastor Alemão', 'Canis lupus familiaris', '200000003'),
(31, NULL, 'Whiskers', 'Inteiro', '2024-01-15', 'M', NULL, 3, 'Siamês', 'Felis catus', '200000003');

-- 16. FILIACAO (Depende de Ficha - Auto-relacionamento)
INSERT INTO filiacao (idAnimal, pai, mae)
VALUES
(4, NULL, 2), -- Luna (Siamês) é filha de Mimi

-- FAMÍLIA LABRADOR RETRIEVER (4 GERAÇÕES)
(7, 5, 6),
(8, 5, 6),
(9, 7, 8),
(10, 7, 8),
(11, 9, 10),
(12, 9, 10),
(13, 9, 10),

-- FAMÍLIA GOLDEN RETRIEVER (3 GERAÇÕES)
(16, 14, 15),
(17, 14, 15),
(18, 16, 17),
(19, 16, 17),

-- FAMÍLIA PERSA (4 GERAÇÕES)
(22, 20, 21),
(23, 20, 21),
(24, 22, 23),
(25, 22, 23),
(26, 24, 25),
(27, 24, 25),
(29, 28, NULL);

-- 17. ALERGIAS (Depende de Ficha)
INSERT INTO alergias (idAnimal, alergia)
VALUES (1, 'Picada de pulga'),
       (2, 'Pólen'),
       (1, 'Carne de Frango');

-- 18. CORES (Depende de Ficha)
INSERT INTO cores (idAnimal, cor)
VALUES (1, 'Amarelo'),
       (2, 'Branco'),
       (3, 'Cinzento'),
       (4, 'Castanho');

-- 19. OUTRAS_DISTINTIVAS (Depende de Ficha)
INSERT INTO outras_distintivas (idAnimal, distintiva)
VALUES (1, 'Mancha na pata esquerda'),
       (2, 'Cauda curta');

-- 20. SERVICO (Depende de Veterinario, Ficha, Horario)
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao,
                     idAnimal)
VALUES ('2026-01-10 09:30:00', 'Lisboa-Centro', 'Realizado', 'Consulta Rotina', 40, 1001, '2026-01-10', 'adorei', 1),
       ('2026-01-10 10:00:00', 'Lisboa-Centro', 'Agendado', 'Vacinação Anual', 25, 1001, '2026-01-10', NULL, 3),
       ('2026-01-10 11:00:00', 'Porto-Baixa', 'Realizado', 'Cirurgia Pata', 150, 1002, '2026-01-10', 'gostei', 2),
       ('2026-01-10 14:00:00', 'Coimbra-Alta', 'Cancelado', 'Consulta Dermatologia', 50, 1002, '2026-01-10',
        'não vou voltar', 4),
       ('2026-01-10 15:30:00', 'Lisboa-Centro', 'Realizado', 'Desparasitação', 15, 1001, '2026-01-10', 'adorei', 1);


-- 21. RESULTADOS (Depende de Servico)
INSERT INTO resultados (dataHora, localidadeClinica, tipoExame, resultado)
VALUES ('2026-01-10 09:30:00', 'Lisboa-Centro', 'Sangue', 'Hemograma normal'),
       ('2026-01-10 11:00:00', 'Porto-Baixa', 'RX', 'Fratura consolidada');

-- 22. VACINACAO (Depende de Servico)
INSERT INTO vacinacao (dataHora, localidadeClinica, fabricante, tipo)
VALUES ('2026-01-10 10:00:00', 'Lisboa-Centro', 'Pfizer', 'Raiva');

-- 23. CONSULTA (Depende de Servico)
INSERT INTO consulta (dataHora, localidadeClinica, motivo, diagnostico)
VALUES ('2026-01-10 09:30:00', 'Lisboa-Centro', 'Check-up anual', 'Animal saudável'),
       ('2026-01-10 14:00:00', 'Coimbra-Alta', 'Comichão intensa', 'Dermatite alérgica');

-- 24. SINTOMAS (Depende de Consulta)
INSERT INTO sintomas (dataHora, localidadeClinica, sintoma)
VALUES ('2026-01-10 14:00:00', 'Coimbra-Alta', 'Prurido'),
       ('2026-01-10 14:00:00', 'Coimbra-Alta', 'Vermelhidão');

-- 25. MEDIC_PRESCRIT (Depende de Consulta)
INSERT INTO medic_prescrit (dataHora, localidadeClinica, medicacao)
VALUES ('2026-01-10 14:00:00', 'Coimbra-Alta', 'Apoquel 5mg'),
       ('2026-01-10 09:30:00', 'Lisboa-Centro', 'Vitamina C');

-- 26. EXAME_FISICO (Depende de Servico)
INSERT INTO exame_fisico (dataHora, localidadeClinica, temperatura, freqRespiratoria, freqCardiaca, peso)
VALUES ('2026-01-10 09:30:00', 'Lisboa-Centro', 38.5, 20, 80, 28.0),
       ('2026-01-10 11:00:00', 'Porto-Baixa', 39.0, 30, 120, 4.0);

-- 27. DESPARASITACAO (Depende de Servico)
INSERT INTO desparasitacao (dataHora, localidadeClinica, tipo)
VALUES ('2026-01-10 15:30:00', 'Lisboa-Centro', 'Interna e Externa');

-- 28. PRODUTOS_USADOS (Depende de Desparasitacao)
INSERT INTO produtos_usados (dataHora, localidadeClinica, produto)
VALUES ('2026-01-10 15:30:00', 'Lisboa-Centro', 'Bravecto'),
       ('2026-01-10 15:30:00', 'Lisboa-Centro', 'Milbemax');

-- 29. CIRURGIA (Depende de Servico)
INSERT INTO cirurgia (dataHora, localidadeClinica, tipo, notaPos)
VALUES ('2026-01-10 11:00:00', 'Porto-Baixa', 'Ortopédica', 'Recuperação lenta prevista. Manter repouso.');

-- 30. TRATAMENTO_TERAPEUTICO (Depende de Servico)
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao,
                     idAnimal)
VALUES ('2026-01-10 17:00:00', 'Lisboa-Centro', 'Realizado', 'Fisioterapia', 30, 1001, '2026-01-10', 'gostei', 1);

INSERT INTO tratamento_terapeutico (dataHora, localidadeClinica, descricao)
VALUES ('2026-01-10 17:00:00', 'Lisboa-Centro', 'Massagem e laserterapia na pata traseira.');

-- 31. EXAME_COMPLEMENTAR (Depende de Servico)
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao,
                     idAnimal)
VALUES ('2026-01-10 17:30:00', 'Lisboa-Centro', 'Realizado', 'Ecografia', 60, 1001, '2026-01-10', NULL, 2);

INSERT INTO exame_complementar (dataHora, localidadeClinica, tipo)
VALUES ('2026-01-10 17:30:00', 'Lisboa-Centro', 'Ecografia Abdominal');