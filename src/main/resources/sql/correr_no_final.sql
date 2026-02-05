-- Este script foi criado com auxílio de IA,
-- Somente para adicionar dados à base de dados,
-- facilitando a validação dos requisitos funcionais
-- do segundo trabalho prático.

-- ══════════════════════════════════════════════════════════════════════════════
-- SCRIPT: correr_no_final.sql
-- DESCRIÇÃO: Gera horários para 2026 e insere dados de teste
-- ORDEM: Executar DEPOIS do DML.sql
-- ══════════════════════════════════════════════════════════════════════════════

-- ══════════════════════════════════════════════════════════════════════════════
-- PARTE 1: CRIAR E EXECUTAR PROCEDIMENTO DE GERAÇÃO DE HORÁRIOS
-- ══════════════════════════════════════════════════════════════════════════════

DELIMITER $$

DROP PROCEDURE IF EXISTS GerarHorario2026_Completo $$

CREATE PROCEDURE GerarHorario2026_Completo()
BEGIN
    DECLARE v_dataAtual DATE DEFAULT '2026-01-01';
    DECLARE v_fimAno DATE DEFAULT '2026-12-31';

    -- 1. GARANTIR QUE AS CLÍNICAS EXISTEM
    INSERT IGNORE INTO clinica (localidade)
    VALUES ('Lisboa-Centro'),
           ('Porto-Baixa'),
           ('Coimbra-Alta');

    -- 2. LOOP DOS DIAS
    WHILE v_dataAtual <= v_fimAno DO
            -- Verifica Fins de Semana (1=Dom, 7=Sab) e Feriados PT 2026
            IF DAYOFWEEK(v_dataAtual) NOT IN (1, 7) AND v_dataAtual NOT IN (
                                                                            '2026-01-01', '2026-02-17', '2026-04-03', '2026-04-05',
                                                                            '2026-04-25', '2026-05-01', '2026-06-04', '2026-06-10',
                                                                            '2026-08-15', '2026-10-05', '2026-11-01', '2026-12-01',
                                                                            '2026-12-08', '2026-12-25'
                ) THEN
                -- 3. INSERIR HORÁRIOS (INSERT IGNORE para evitar duplicados)
                INSERT IGNORE INTO horario (dataVigor, horaInicial, horaFinal, localidadeClinica)
                SELECT
                    v_dataAtual,
                    CASE
                        WHEN localidade = 'Coimbra-Alta' THEN '10:00:00'
                        ELSE '09:00:00'
                        END,
                    CASE
                        WHEN localidade = 'Coimbra-Alta' THEN '19:00:00'
                        ELSE '18:00:00'
                        END,
                    localidade
                FROM clinica
                WHERE localidade IN ('Lisboa-Centro', 'Porto-Baixa', 'Coimbra-Alta');
            END IF;

            SET v_dataAtual = v_dataAtual + INTERVAL 1 DAY;
        END WHILE;
END $$

DELIMITER ;

-- ══════════════════════════════════════════════════════════════════════════════
-- EXECUTAR O PROCEDIMENTO
-- ══════════════════════════════════════════════════════════════════════════════
CALL GerarHorario2026_Completo();

-- ══════════════════════════════════════════════════════════════════════════════
-- VERIFICAÇÃO: Quantos horários foram criados?
-- ══════════════════════════════════════════════════════════════════════════════
SELECT
    '✓ Horários criados' AS status,
    COUNT(*) AS total,
    MIN(dataVigor) AS primeira_data,
    MAX(dataVigor) AS ultima_data
FROM horario
WHERE YEAR(dataVigor) = 2026;

-- ══════════════════════════════════════════════════════════════════════════════
-- PARTE 2: CRIAR HORÁRIOS DE 2025 (Para serviços cancelados)
-- ══════════════════════════════════════════════════════════════════════════════
INSERT IGNORE INTO horario (dataVigor, horaInicial, horaFinal, localidadeClinica)
VALUES
    ('2025-10-15', '09:00:00', '18:00:00', 'Lisboa-Centro'),
    ('2025-11-05', '09:00:00', '18:00:00', 'Lisboa-Centro'),
    ('2025-12-10', '09:00:00', '18:00:00', 'Lisboa-Centro'),
    ('2025-12-20', '09:00:00', '18:00:00', 'Porto-Baixa');

-- ══════════════════════════════════════════════════════════════════════════════
-- PARTE 3: INSERIR ANIMAIS DE TESTE (Para Req 4.5, 4.6)
-- ══════════════════════════════════════════════════════════════════════════════

-- Animais idosos (ultrapassaram expectativa de vida) - Req 4.5
INSERT INTO ficha (idAnimal, nTransponder, nome, estadoReprodutivo, dataNascimento, sexo, fotografia, peso, raca, especie, nifCliente)
VALUES
    (32, NULL, 'Veterano', 'Castrado', '2010-01-15', 'M', NULL, 35, 'Labrador Retriever', 'Canis lupus familiaris', '123456789'),
    (33, NULL, 'Anciã', 'Esterilizada', '2009-06-20', 'F', NULL, 30, 'Labrador Retriever', 'Canis lupus familiaris', '987654321'),
    (34, NULL, 'Matusalém', 'Castrado', '2007-03-10', 'M', NULL, 6, 'Persa', 'Felis catus', '200000001'),
    (35, NULL, 'Centenária', 'Esterilizada', '2008-11-05', 'F', NULL, 5, 'Persa', 'Felis catus', '200000002');

-- Animais com excesso de peso - Req 4.6
INSERT INTO ficha (idAnimal, nTransponder, nome, estadoReprodutivo, dataNascimento, sexo, fotografia, peso, raca, especie, nifCliente)
VALUES
    (37, NULL, 'Gordinho', 'Inteiro', '2020-05-10', 'M', NULL, 38, 'Labrador Retriever', 'Canis lupus familiaris', '123456789'),
    (38, NULL, 'Rechonchuda', 'Inteira', '2019-03-15', 'F', NULL, 42, 'Labrador Retriever', 'Canis lupus familiaris', '123456789'),
    (39, NULL, 'Fofo Demais', 'Castrado', '2021-07-20', 'M', NULL, 7, 'Persa', 'Felis catus', '987654321'),
    (40, NULL, 'Bolinha', 'Esterilizada', '2020-09-10', 'F', NULL, 8, 'Persa', 'Felis catus', '987654321');

-- ══════════════════════════════════════════════════════════════════════════════
-- PARTE 4: INSERIR SERVIÇOS CANCELADOS (Para Req 4.7 - Último trimestre)
-- ══════════════════════════════════════════════════════════════════════════════
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao, idAnimal)
VALUES
    ('2025-10-15 10:00:00', 'Lisboa-Centro', 'Cancelado', 'Consulta Rotina', 40, 1001, '2025-10-15', NULL, 1),
    ('2025-11-05 11:30:00', 'Lisboa-Centro', 'Cancelado', 'Vacinação', 25, 1001, '2025-11-05', NULL, 1),
    ('2025-12-10 14:00:00', 'Lisboa-Centro', 'Cancelado', 'Desparasitação', 15, 1001, '2025-12-10', NULL, 37),
    ('2025-12-20 09:00:00', 'Porto-Baixa', 'Cancelado', 'Consulta', 40, 1002, '2025-12-20', NULL, 39);

-- ══════════════════════════════════════════════════════════════════════════════
-- PARTE 5: INSERIR SERVIÇOS AGENDADOS (Para Req 4.8 - Próxima semana)
-- ══════════════════════════════════════════════════════════════════════════════
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao, idAnimal)
VALUES
-- Segunda, 1 Jun 2026
('2026-06-01 09:30:00', 'Lisboa-Centro', 'Agendado', 'Consulta Rotina', 40, 1001, '2026-06-01', NULL, 11),
('2026-06-01 10:30:00', 'Lisboa-Centro', 'Agendado', 'Vacinação', 25, 1001, '2026-06-01', NULL, 12),
('2026-06-01 14:00:00', 'Porto-Baixa', 'Agendado', 'Exame Físico', 30, 1002, '2026-06-01', NULL, 18),

-- Terça, 2 Jun 2026
('2026-06-02 11:00:00', 'Lisboa-Centro', 'Agendado', 'Desparasitação', 15, 1001, '2026-06-02', NULL, 26),
('2026-06-02 15:30:00', 'Coimbra-Alta', 'Agendado', 'Consulta Dermatologia', 50, 1002, '2026-06-02', NULL, 20),

-- Quarta, 3 Jun 2026
('2026-06-03 10:00:00', 'Lisboa-Centro', 'Agendado', 'Cirurgia Menor', 120, 1001, '2026-06-03', NULL, 32),
('2026-06-03 14:30:00', 'Porto-Baixa', 'Agendado', 'Tratamento Terapêutico', 35, 1002, '2026-06-03', NULL, 28),

-- Quinta, 4 Jun 2026 (Feriado Corpo de Deus, mas vamos usar 5 Jun)
('2026-06-05 09:00:00', 'Lisboa-Centro', 'Agendado', 'Exame Complementar', 60, 1001, '2026-06-05', NULL, 22),

-- Sexta, 6 Jun 2026 (Sábado, usar 8 Jun Segunda)
('2026-06-08 10:30:00', 'Lisboa-Centro', 'Agendado', 'Vacinação Anual', 25, 1001, '2026-06-08', NULL, 14),
('2026-06-08 15:00:00', 'Porto-Baixa', 'Agendado', 'Desparasitação Externa', 20, 1002, '2026-06-08', NULL, 16);

-- ══════════════════════════════════════════════════════════════════════════════
-- PARTE 6: VERIFICAÇÃO FINAL
-- ══════════════════════════════════════════════════════════════════════════════

-- Ver animais de teste
SELECT '✓ Animais de teste inseridos' AS status, COUNT(*) AS total
FROM ficha WHERE idAnimal >= 32;

-- Ver serviços de teste
SELECT
    '✓ Serviços de teste criados' AS status,
    COUNT(*) AS total_servicos,
    SUM(CASE WHEN estado = 'Agendado' THEN 1 ELSE 0 END) AS agendados,
    SUM(CASE WHEN estado = 'Cancelado' THEN 1 ELSE 0 END) AS cancelados
FROM servico
WHERE (YEAR(dataHora) = 2025 AND MONTH(dataHora) >= 10)
   OR (YEAR(dataHora) = 2026 AND MONTH(dataHora) = 6);








-- ══════════════════════════════════════════════════════════════════════════════
-- TESTE REQ 4.8: AGENDAMENTOS PARA PRÓXIMA SEMANA (27 DEZ 2025 → 3 JAN 2026)
-- Data de hoje: 27 Dezembro 2025 (Sábado)
-- ══════════════════════════════════════════════════════════════════════════════

-- 1. CRIAR HORÁRIOS PARA OS DIAS ÚTEIS DA PRÓXIMA SEMANA
INSERT IGNORE INTO horario (dataVigor, horaInicial, horaFinal, localidadeClinica)
VALUES
-- Segunda, 29 Dez 2025
('2025-12-29', '09:00:00', '18:00:00', 'Lisboa-Centro'),
('2025-12-29', '09:00:00', '18:00:00', 'Porto-Baixa'),
('2025-12-29', '10:00:00', '19:00:00', 'Coimbra-Alta'),

-- Terça, 30 Dez 2025
('2025-12-30', '09:00:00', '18:00:00', 'Lisboa-Centro'),
('2025-12-30', '09:00:00', '18:00:00', 'Porto-Baixa'),
('2025-12-30', '10:00:00', '19:00:00', 'Coimbra-Alta'),

-- Quarta, 31 Dez 2025 (Véspera de Ano Novo - meio dia)
('2025-12-31', '09:00:00', '13:00:00', 'Lisboa-Centro'),
('2025-12-31', '09:00:00', '13:00:00', 'Porto-Baixa'),
('2025-12-31', '10:00:00', '14:00:00', 'Coimbra-Alta'),

-- Sexta, 2 Jan 2026 (volta ao normal)
('2026-01-02', '09:00:00', '18:00:00', 'Lisboa-Centro'),
('2026-01-02', '09:00:00', '18:00:00', 'Porto-Baixa'),
('2026-01-02', '10:00:00', '19:00:00', 'Coimbra-Alta');

-- 2. INSERIR SERVIÇOS AGENDADOS PARA PRÓXIMA SEMANA
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao, idAnimal)
VALUES
-- ═══════════════════════════════════════════
-- SEGUNDA, 29 DEZ 2025
-- ═══════════════════════════════════════════
('2025-12-29 09:30:00', 'Lisboa-Centro', 'Agendado', 'Consulta Rotina', 40, 1001, '2025-12-29', NULL, 5),
('2025-12-29 10:30:00', 'Lisboa-Centro', 'Agendado', 'Vacinação Raiva', 25, 1001, '2025-12-29', NULL, 11),
('2025-12-29 11:30:00', 'Porto-Baixa', 'Agendado', 'Exame Físico', 30, 1002, '2025-12-29', NULL, 14),
('2025-12-29 14:00:00', 'Coimbra-Alta', 'Agendado', 'Desparasitação', 15, 1002, '2025-12-29', NULL, 20),

-- ═══════════════════════════════════════════
-- TERÇA, 30 DEZ 2025
-- ═══════════════════════════════════════════
('2025-12-30 09:00:00', 'Lisboa-Centro', 'Agendado', 'Cirurgia Castração', 150, 1001, '2025-12-30', NULL, 30),
('2025-12-30 11:00:00', 'Porto-Baixa', 'Agendado', 'Consulta Dermatologia', 50, 1002, '2025-12-30', NULL, 22),
('2025-12-30 14:30:00', 'Lisboa-Centro', 'Agendado', 'Ecografia Abdominal', 60, 1001, '2025-12-30', NULL, 24),
('2025-12-30 16:00:00', 'Coimbra-Alta', 'Agendado', 'Tratamento Terapêutico', 35, 1002, '2025-12-30', NULL, 16),

-- ═══════════════════════════════════════════
-- QUARTA, 31 DEZ 2025 (Meio dia - Véspera)
-- ═══════════════════════════════════════════
('2025-12-31 09:30:00', 'Lisboa-Centro', 'Agendado', 'Consulta Urgência', 45, 1001, '2025-12-31', NULL, 28),
('2025-12-31 10:30:00', 'Porto-Baixa', 'Agendado', 'Vacinação Múltipla', 30, 1002, '2025-12-31', NULL, 18),
('2025-12-31 11:00:00', 'Coimbra-Alta', 'Agendado', 'Exame Sangue', 40, 1002, '2025-12-31', NULL, 26),

-- ═══════════════════════════════════════════
-- SEXTA, 2 JAN 2026 (Primeiro dia útil do ano)
-- ═══════════════════════════════════════════
('2026-01-02 09:00:00', 'Lisboa-Centro', 'Agendado', 'Consulta Pós-Operatória', 35, 1001, '2026-01-02', NULL, 30),
('2026-01-02 10:00:00', 'Porto-Baixa', 'Agendado', 'Desparasitação Externa', 20, 1002, '2026-01-02', NULL, 7),
('2026-01-02 11:30:00', 'Lisboa-Centro', 'Agendado', 'Radiografia', 55, 1001, '2026-01-02', NULL, 9),
('2026-01-02 14:00:00', 'Coimbra-Alta', 'Agendado', 'Consulta Geriátrica', 50, 1002, '2026-01-02', NULL, 32),
('2026-01-02 15:30:00', 'Lisboa-Centro', 'Agendado', 'Limpeza Dentária', 70, 1001, '2026-01-02', NULL, 34);

-- ══════════════════════════════════════════════════════════════════════════════
-- VERIFICAÇÃO IMEDIATA
-- ══════════════════════════════════════════════════════════════════════════════
SELECT
    '✅ Agendamentos para próxima semana inseridos!' AS status,
    COUNT(*) AS total_agendamentos,
    MIN(DATE(dataHora)) AS primeira_data,
    MAX(DATE(dataHora)) AS ultima_data
FROM servico
WHERE estado = 'Agendado'
  AND dataHora BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- ══════════════════════════════════════════════════════════════════════════════
-- FIM DO SCRIPT
-- ══════════════════════════════════════════════════════════════════════════════







-- ══════════════════════════════════════════════════════════════════════════════
-- TESTE REQ 2.4, 2.5, 2.6: AGENDAMENTOS PARA HOJE (27 DEZ 2025)
-- Para testar Lista de Chamada do Veterinário
-- ══════════════════════════════════════════════════════════════════════════════

-- 1. CRIAR HORÁRIO PARA HOJE (Sábado, 27 Dez 2025)
INSERT IGNORE INTO horario (dataVigor, horaInicial, horaFinal, localidadeClinica)
VALUES
    ('2025-12-27', '09:00:00', '18:00:00', 'Lisboa-Centro'),
    ('2025-12-27', '09:00:00', '18:00:00', 'Porto-Baixa'),
    ('2025-12-27', '10:00:00', '19:00:00', 'Coimbra-Alta');

-- 2. INSERIR AGENDAMENTOS PARA HOJE COM DIFERENTES HORÁRIOS
-- (Para testar ordenação por hora - Req 2.4)
INSERT INTO servico (dataHora, localidadeClinica, estado, descricao, custo, veterinarioEscalado, diaServico, avaliacao, idAnimal)
VALUES
-- ═══════════════════════════════════════════════════════════════════════
-- VETERINÁRIO 1001 (maria_vet) - Login: maria_vet / hash123
-- ═══════════════════════════════════════════════════════════════════════

-- 09:00 - Primeira consulta do dia
('2025-12-27 09:00:00', 'Lisboa-Centro', 'Agendado', 'Consulta Rotina - Max', 40, 1001, '2025-12-27', NULL, 1),

-- 09:45 - Segunda consulta
('2025-12-27 09:45:00', 'Lisboa-Centro', 'Agendado', 'Vacinação - Luna', 25, 1001, '2025-12-27', NULL, 2),

-- 10:30 - Terceira consulta
('2025-12-27 10:30:00', 'Lisboa-Centro', 'Agendado', 'Exame Físico - Bella', 30, 1001, '2025-12-27', NULL, 3),

-- 11:15 - Quarta consulta
('2025-12-27 11:15:00', 'Lisboa-Centro', 'Agendado', 'Desparasitação - Rocky', 15, 1001, '2025-12-27', NULL, 4),

-- 14:00 - Consulta da tarde
('2025-12-27 14:00:00', 'Lisboa-Centro', 'Agendado', 'Cirurgia Menor - Charlie', 120, 1001, '2025-12-27', NULL, 5),

-- 15:30 - Consulta dermatologia
('2025-12-27 15:30:00', 'Lisboa-Centro', 'Agendado', 'Dermatologia - Mia', 50, 1001, '2025-12-27', NULL, 6),

-- 16:45 - Última consulta
('2025-12-27 16:45:00', 'Lisboa-Centro', 'Agendado', 'Tratamento Terapêutico - Simba', 35, 1001, '2025-12-27', NULL, 7),

-- ═══════════════════════════════════════════════════════════════════════
-- VETERINÁRIO 1002 (joão_vet) - Login: joao_vet / hash123
-- ═══════════════════════════════════════════════════════════════════════

('2025-12-27 09:30:00', 'Porto-Baixa', 'Agendado', 'Consulta Geriátrica - Senior', 50, 1002, '2025-12-27', NULL, 8),
('2025-12-27 11:00:00', 'Porto-Baixa', 'Agendado', 'Ecografia - Fluffy', 60, 1002, '2025-12-27', NULL, 9),
('2025-12-27 14:30:00', 'Porto-Baixa', 'Agendado', 'Vacinação Anual - Buddy', 25, 1002, '2025-12-27', NULL, 10),
('2025-12-27 16:00:00', 'Porto-Baixa', 'Agendado', 'Exame Complementar - Whiskers', 40, 1002, '2025-12-27', NULL, 11);

-- ══════════════════════════════════════════════════════════════════════════════
-- 3. VERIFICAR DADOS INSERIDOS
-- ══════════════════════════════════════════════════════════════════════════════

-- Ver agendamentos de hoje para maria_vet (1001)
SELECT
    '✅ Agendamentos HOJE para maria_vet (1001):' AS status,
    COUNT(*) AS total
FROM servico
WHERE veterinarioEscalado = 1001
  AND diaServico = '2025-12-27'
  AND estado = 'Agendado';

-- Ver agendamentos de hoje para joão_vet (1002)
SELECT
    '✅ Agendamentos HOJE para joao_vet (1002):' AS status,
    COUNT(*) AS total
FROM servico
WHERE veterinarioEscalado = 1002
  AND diaServico = '2025-12-27'
  AND estado = 'Agendado';

-- Listar todos os agendamentos de hoje ORDENADOS POR HORA
SELECT
    TIME(dataHora) AS hora,
    CONCAT('Vet ', veterinarioEscalado) AS veterinario,
    descricao,
    localidadeClinica,
    idAnimal
FROM servico
WHERE diaServico = '2025-12-27'
  AND estado = 'Agendado'
ORDER BY dataHora ASC;
-- ══════════════════════════════════════════════════════════════════════════════
-- FIM DO SCRIPT
-- ══════════════════════════════════════════════════════════════════════════════

SELECT '✅ Todos os dados de teste inseridos com sucesso!' AS resultado;
