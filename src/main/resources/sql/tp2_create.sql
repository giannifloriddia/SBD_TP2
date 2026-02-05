-- 1. CLINICA
CREATE TABLE clinica
(
    localidade     varchar(45) NOT NULL COMMENT 'Identificador único da clínica e nome da localidade',
    arteria        varchar(45) NOT NULL COMMENT 'Rua ou avenida',
    numero         varchar(5)  NOT NULL COMMENT 'Número da porta',
    andar          varchar(4)  DEFAULT NULL COMMENT 'Andar (opcional)',
    codPostal      varchar(10) NOT NULL COMMENT 'Código postal formato XXXX-XXX',
    coordenadasGeo varchar(45) NOT NULL COMMENT 'Coordenadas GPS',
    PRIMARY KEY (localidade)
) COMMENT ='Tabela que armazena as clínicas da rede';

-- 2. HORARIO
CREATE TABLE horario
(
    dataVigor         date NOT NULL COMMENT 'Dia específico de funcionamento',
    horaInicial       time,
    horaFinal         time,
    localidadeClinica varchar(45) NOT NULL,
    PRIMARY KEY (dataVigor, localidadeClinica),
    KEY idx_horario_localidade (localidadeClinica),
    CONSTRAINT fk_horario_localidadeClinica FOREIGN KEY (localidadeClinica) REFERENCES clinica (localidade)
) COMMENT ='Horários de funcionamento de cada clínica por dia específico';

-- 3. UTILIZADOR (NOVA TABELA PARA LOGIN)
CREATE TABLE utilizador
(
    idUtilizador int          NOT NULL AUTO_INCREMENT,
    username     varchar(50)  NOT NULL,
    password     varchar(255) NOT NULL COMMENT 'Password deve ser guardada com Hash',
    tipoUser     ENUM('Veterinario', 'Rececionista', 'Cliente', 'Gerente') NOT NULL COMMENT 'Papel do utilizador no sistema',
    PRIMARY KEY (idUtilizador),
    UNIQUE KEY idx_username (username)
) COMMENT ='Tabela central de autenticação para login';

-- 4. GERENTE (NOVA TABELA)
CREATE TABLE gerente
(
    idGerente    int          NOT NULL AUTO_INCREMENT,
    nome         varchar(255) NOT NULL,
    idUtilizador int          NOT NULL,
    PRIMARY KEY (idGerente),
    UNIQUE KEY idx_gerente_user (idUtilizador),
    CONSTRAINT fk_gerente_utilizador FOREIGN KEY (idUtilizador) REFERENCES utilizador (idUtilizador)
) COMMENT ='Perfil de gerente associado a um login';

-- 5. VETERINARIO (Atualizado com Login)
CREATE TABLE veterinario
(
    nlicenca     int          NOT NULL COMMENT 'Número da cédula profissional',
    nome         varchar(255) NOT NULL,
    idUtilizador int          DEFAULT NULL COMMENT 'Ligação à conta de login',
    PRIMARY KEY (nlicenca),
    UNIQUE KEY idx_vet_user (idUtilizador),
    CONSTRAINT fk_veterinario_utilizador FOREIGN KEY (idUtilizador) REFERENCES utilizador (idUtilizador)
) COMMENT ='Registo dos médicos veterinários com acesso ao sistema';

-- 6. CLIENTE (Atualizado com Login Opcional)
CREATE TABLE cliente
(
    nif            varchar(9)   NOT NULL COMMENT 'NIF do cliente (PK)',
    nomeCompleto   varchar(255) NOT NULL,
    prefLinguCult  varchar(45)  DEFAULT NULL,
    distrito       varchar(45)  DEFAULT NULL,
    freguesia      varchar(45)  DEFAULT NULL,
    concelho       varchar(45)  DEFAULT NULL,
    moradaCompleta varchar(100) NOT NULL,
    idUtilizador   int          DEFAULT NULL COMMENT 'Ligação opcional: cliente pode não ter conta online',
    PRIMARY KEY (nif),
    UNIQUE KEY idx_cliente_user (idUtilizador),
    CONSTRAINT fk_cliente_utilizador FOREIGN KEY (idUtilizador) REFERENCES utilizador (idUtilizador)
) COMMENT ='Tabela mãe de clientes (pessoas ou empresas)';

-- 7. CONTACTOS
CREATE TABLE contactos
(
    clienteNIF varchar(9)  NOT NULL,
    contacto   varchar(45) NOT NULL,
    PRIMARY KEY (contacto, clienteNIF),
    KEY fk_cliente_idx (clienteNIF),
    CONSTRAINT fk_contactos_clienteNIF FOREIGN KEY (clienteNIF) REFERENCES cliente (nif)
) COMMENT ='Contactos multivalorados dos clientes';

-- 8. EMPRESA (Especialização de Cliente)
CREATE TABLE empresa
(
    nif           varchar(9)     NOT NULL,
    capitalSocial decimal(15, 2) NOT NULL,
    PRIMARY KEY (nif),
    CONSTRAINT fk_empresa_nif FOREIGN KEY (nif) REFERENCES cliente (nif)
) COMMENT ='Subtipo de cliente: Empresa';

-- 9. ESPECIE
CREATE TABLE especie
(
    nomeCientifico  varchar(45) NOT NULL,
    nomeComum       varchar(45) NOT NULL,
    regimeAlimentar ENUM('Herbívoro', 'Carnívoro', 'Omnívoro', 'Granívoro/Frugívoro') NOT NULL,
    vocalizacao     varchar(45) NOT NULL,
    PRIMARY KEY (nomeCientifico)
) COMMENT ='Catálogo de espécies';

-- 10. PADROES_ATIVIDADE
CREATE TABLE padroes_atividade
(
    nomeCientifico  varchar(45) NOT NULL,
    padraoAtividade ENUM('diurno', 'noturno', 'crepuscular') NOT NULL,
    PRIMARY KEY (nomeCientifico, padraoAtividade),
    CONSTRAINT fk_padroes_atividade_nomeCientifico FOREIGN KEY (nomeCientifico) REFERENCES especie (nomeCientifico)
);

-- 11. RACA
CREATE TABLE raca
(
    nomeRaca              varchar(45)   NOT NULL,
    pesoAdulto            decimal(6, 2) NOT NULL,
    expectativaVida       int           NOT NULL,
    comprimentoAdulto     varchar(45)   NOT NULL,
    porte                 varchar(45)   NOT NULL,
    nomeCientificoEspecie varchar(45)   NOT NULL,
    PRIMARY KEY (nomeRaca, nomeCientificoEspecie),
    KEY idx_raca_especie (nomeCientificoEspecie),
    CONSTRAINT fk_raca_nomeCientifico_Especie FOREIGN KEY (nomeCientificoEspecie) REFERENCES especie (nomeCientifico)
);

-- 12. CUIDADOS_ESPECIFICOS
CREATE TABLE cuidados_especificos
(
    nomeRaca              varchar(45) NOT NULL,
    nomeCientificoEspecie varchar(45) NOT NULL,
    cuidado               varchar(45) NOT NULL,
    PRIMARY KEY (nomeRaca, nomeCientificoEspecie, cuidado),
    CONSTRAINT fk_cuidados_especificos_raca FOREIGN KEY (nomeRaca, nomeCientificoEspecie) REFERENCES raca (nomeRaca, nomeCientificoEspecie)
);

-- 13. PREDISPGENETICAS
CREATE TABLE predispgeneticas
(
    nomeRaca              varchar(45)  NOT NULL,
    nomeCientificoEspecie varchar(45)  NOT NULL,
    predisposicao         varchar(255) NOT NULL,
    PRIMARY KEY (nomeRaca, nomeCientificoEspecie, predisposicao),
    CONSTRAINT fk_predispgeneticas_raca FOREIGN KEY (nomeRaca, nomeCientificoEspecie) REFERENCES raca (nomeRaca, nomeCientificoEspecie)
);

-- 14. RECECIONISTA (Atualizado com Login)
CREATE TABLE rececionista
(
    idRececionista    int          NOT NULL AUTO_INCREMENT,
    nome              varchar(255) NOT NULL,
    idUtilizador      int          NOT NULL COMMENT 'Ligação à conta de login',
    localidadeClinica varchar(45)  NOT NULL,
    PRIMARY KEY (idRececionista),
    UNIQUE KEY idx_rec_user (idUtilizador),
    CONSTRAINT fk_rececionista_utilizador FOREIGN KEY (idUtilizador) REFERENCES utilizador (idUtilizador),
    CONSTRAINT fK_clinica_associada FOREIGN KEY (localidadeClinica) REFERENCES clinica (localidade)
) COMMENT ='Staff de receção com acesso ao sistema';

-- 15. FICHA (ANIMAL)
CREATE TABLE ficha
(
    idAnimal          int            NOT NULL AUTO_INCREMENT,
    nTransponder      char(15)       DEFAULT NULL COMMENT 'Microchip opcional',
    nome              varchar(45)    NOT NULL,
    estadoReprodutivo varchar(45)    NOT NULL,
    dataNascimento    date           NOT NULL,
    sexo              ENUM('M', 'F', 'X') NOT NULL,
    fotografia        varchar(500)    DEFAULT NULL,
    peso              decimal(10, 0) NOT NULL,
    raca              varchar(45)    NOT NULL,
    especie           varchar(45)    NOT NULL,
    nifCliente        varchar(9)     DEFAULT NULL,
    PRIMARY KEY (idAnimal),
    KEY idx_ficha_cliente (nifCliente),
    KEY idx_ficha_raca (raca, especie),
    CONSTRAINT fk_ficha_nifCliente FOREIGN KEY (nifCliente) REFERENCES cliente (nif),
    CONSTRAINT fk_ficha_raca FOREIGN KEY (raca, especie) REFERENCES raca (nomeRaca, nomeCientificoEspecie)
) COMMENT ='Ficha clínica do animal';

-- 16. FILIACAO
CREATE TABLE filiacao
(
    idAnimal int NOT NULL,
    pai      int DEFAULT NULL,
    mae      int DEFAULT NULL,
    PRIMARY KEY (idAnimal),
    CONSTRAINT fk_filiacao_idAnimal FOREIGN KEY (idAnimal) REFERENCES ficha (idAnimal),
    CONSTRAINT fk_pai FOREIGN KEY (pai) REFERENCES ficha (idAnimal),
    CONSTRAINT fk_mae FOREIGN KEY (mae) REFERENCES ficha (idAnimal)
);

-- 17. ALERGIAS
CREATE TABLE alergias
(
    idAnimal int         NOT NULL,
    alergia  varchar(45) NOT NULL,
    PRIMARY KEY (idAnimal, alergia),
    CONSTRAINT fk_alergias_idAnimal FOREIGN KEY (idAnimal) REFERENCES ficha (idAnimal)
);

-- 18. CORES
CREATE TABLE cores
(
    idAnimal int         NOT NULL,
    cor      varchar(20) NOT NULL,
    PRIMARY KEY (idAnimal, cor),
    CONSTRAINT fk_cores_idAnimal FOREIGN KEY (idAnimal) REFERENCES ficha (idAnimal)
);

-- 19. OUTRAS_DISTINTIVAS
CREATE TABLE outras_distintivas
(
    idAnimal   int         NOT NULL,
    distintiva varchar(45) NOT NULL,
    PRIMARY KEY (idAnimal, distintiva),
    CONSTRAINT fk_outras_distintivas_idAnimal FOREIGN KEY (idAnimal) REFERENCES ficha (idAnimal)
);

-- 20. SERVICO
CREATE TABLE servico
(
    dataHora            datetime     NOT NULL,
    localidadeClinica   varchar(45)  NOT NULL, 
    
    estado              ENUM('Agendado', 'Re-agendado', 'Cancelado', 'Realizado') NOT NULL,
    descricao           varchar(255) NOT NULL,
    custo               decimal(10, 0) DEFAULT NULL,
    veterinarioEscalado int          NOT NULL,
    diaServico           date         NOT NULL, 
    avaliacao           ENUM('adorei', 'gostei', 'não vou voltar') DEFAULT NULL,
    idAnimal            int          NOT NULL,
    
    PRIMARY KEY (dataHora, localidadeClinica), 
    
    KEY idx_servico_vet (veterinarioEscalado),
    KEY idx_servico_animal (idAnimal),
    KEY idx_servico_horario (diaServico, localidadeClinica),
    
    CONSTRAINT fk_servico_veterinario FOREIGN KEY (veterinarioEscalado) REFERENCES veterinario (nlicenca),
    CONSTRAINT fk_servico_animal FOREIGN KEY (idAnimal) REFERENCES ficha (idAnimal),
    CONSTRAINT fk_servico_horario FOREIGN KEY (diaServico, localidadeClinica) REFERENCES horario (dataVigor, localidadeClinica)
) COMMENT ='Tabela central de eventos/serviços';

-- 21. Histórico (VIEW):
CREATE VIEW historico AS
SELECT 
    idAnimal, 
    dataHora,
    descricao,
    estado,
    custo,
    avaliacao
FROM servico
WHERE estado = 'Realizado'; -- Um serviço vai para o histórico após ser realizado

-- 22. RESULTADOS
CREATE TABLE resultados
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    tipoExame         varchar(45) NOT NULL,
    resultado         text        NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_resultados_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 23. VACINACAO
CREATE TABLE vacinacao
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    fabricante        varchar(45) NOT NULL,
    tipo              varchar(45) NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_vacinacao_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 24. CONSULTA
CREATE TABLE consulta
(
    dataHora          datetime     NOT NULL,
    localidadeClinica varchar(45)  NOT NULL,
    motivo            varchar(255) NOT NULL,
    diagnostico       text         NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_consulta_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 25. SINTOMAS
CREATE TABLE sintomas
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    sintoma           varchar(45) NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica, sintoma),
    CONSTRAINT fk_sintomas_consulta FOREIGN KEY (dataHora, localidadeClinica) REFERENCES consulta (dataHora, localidadeClinica)
);

-- 26. MEDIC_PRESCRIT
CREATE TABLE medic_prescrit
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    medicacao         varchar(45) NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica, medicacao),
    CONSTRAINT fk_medic_consulta FOREIGN KEY (dataHora, localidadeClinica) REFERENCES consulta (dataHora, localidadeClinica)
);

-- 27. EXAME_FISICO
CREATE TABLE exame_fisico
(
    dataHora          datetime      NOT NULL,
    localidadeClinica varchar(45)   NOT NULL,
    temperatura       decimal(5, 2) NOT NULL,
    freqRespiratoria  float         NOT NULL,
    freqCardiaca      float         NOT NULL,
    peso              float         NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_exame_fisico_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 28. DESPARASITACAO
CREATE TABLE desparasitacao
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    tipo              varchar(45) NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_desparasit_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 29. PRODUTOS_USADOS
CREATE TABLE produtos_usados
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    produto           varchar(45) NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica, produto),
    CONSTRAINT fk_produtos_desparasit FOREIGN KEY (dataHora, localidadeClinica) REFERENCES desparasitacao (dataHora, localidadeClinica)
);

-- 30. CIRURGIA
CREATE TABLE cirurgia
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    tipo              varchar(45) NOT NULL,
    notaPos           text        DEFAULT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_cirurgia_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 31. TRATAMENTO_TERAPEUTICO
CREATE TABLE tratamento_terapeutico
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    descricao         text        NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_tratamento_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);

-- 32. EXAME_COMPLEMENTAR
CREATE TABLE exame_complementar
(
    dataHora          datetime    NOT NULL,
    localidadeClinica varchar(45) NOT NULL,
    tipo              varchar(45) NOT NULL,
    PRIMARY KEY (dataHora, localidadeClinica),
    CONSTRAINT fk_exame_comp_servico FOREIGN KEY (dataHora, localidadeClinica) REFERENCES servico (dataHora, localidadeClinica)
);