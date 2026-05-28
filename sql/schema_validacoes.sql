CREATE TABLE dim_ano (
    id_ano INT IDENTITY(1,1) PRIMARY KEY,
    ano INT NOT NULL
);

CREATE TABLE dim_dre (
    id_dre INT IDENTITY(1,1) PRIMARY KEY,
    conta VARCHAR(200) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    ordem INT NOT NULL
);

CREATE TABLE fato_dre (
    id_fato INT IDENTITY(1,1) PRIMARY KEY,
    id_ano INT NOT NULL,
    id_conta_dre INT NOT NULL,
    valor DECIMAL(18,2),

    CONSTRAINT fk_fato_ano
        FOREIGN KEY (id_ano) REFERENCES dim_ano(id_ano),
    CONSTRAINT fk_fato_dre
        FOREIGN KEY (id_conta_dre) REFERENCES dim_dre(id_dre)
);

-- Validacao de quantidade de registros carregados por ano.
SELECT 
    a.ano,
    COUNT(*) AS qtd_registros
FROM fato_dre f
JOIN dim_ano a
    ON f.id_ano = a.id_ano
GROUP BY a.ano;

-- Validacao de duplicidades por ano e conta da DRE.
SELECT
    id_ano,
    id_conta_dre,
    COUNT(*) AS qtd_registros
FROM fato_dre
GROUP BY
    id_ano,
    id_conta_dre
HAVING COUNT(*) > 1;

-- Consulta base para analise comparativa entre 2023 e 2024.
SELECT
    d.conta,
    d.tipo,
    d.ordem,
    SUM(CASE WHEN a.ano = 2023 THEN f.valor END) AS valor_2023,
    SUM(CASE WHEN a.ano = 2024 THEN f.valor END) AS valor_2024
FROM fato_dre f
JOIN dim_ano a
    ON f.id_ano = a.id_ano
JOIN dim_dre d
    ON f.id_conta_dre = d.id_dre
GROUP BY
    d.conta,
    d.tipo,
    d.ordem
ORDER BY d.ordem;
