# DRE Analitica Magazine Luiza

Projeto de portifolio em Engenharia de Dados e Business Intelligence aplicado a demonstrativos financeiros da Magazine Luiza. O objetivo foi transformar arquivos de DRE em uma base analitica estruturada, carregar os dados em SQL Server e construir visualizacoes no Power BI para comparar indicadores entre 2023 e 2024.

## Visao geral

Este projeto simula um fluxo completo de dados, saindo de arquivos Excel/CSV ate um modelo dimensional consumido em dashboard. A proposta e mostrar dominio pratico de:

- limpeza e padronizacao de dados financeiros com Python;
- modelagem relacional/dimensional para analise de DRE;
- carga de dados em SQL Server;
- validacoes em SQL para consistencia dos registros;
- construcao de dashboard no Power BI para suporte a decisao.

## Problema de negocio

A DRE concentra informacoes essenciais sobre receita, custos, despesas e resultado. Em arquivos soltos, esses dados ficam dificeis de comparar, auditar e reutilizar. O projeto organiza as contas da DRE em uma estrutura analitica, permitindo comparar anos, identificar variacoes e disponibilizar os dados para visualizacao executiva.

## Arquitetura do projeto

```mermaid
flowchart LR
    A["Arquivos Excel/CSV da DRE"] --> B["Python + pandas"]
    B --> C["Tratamento e padronizacao"]
    C --> D["SQL Server"]
    D --> E["Modelo dimensional"]
    E --> F["Power BI"]
    F --> G["Dashboard analitico"]
```

## Stack utilizada

- **Python**: ingestao e tratamento dos arquivos.
- **pandas**: leitura, limpeza e padronizacao dos dados.
- **pyodbc**: conexao com SQL Server.
- **SQL Server**: persistencia e modelagem das tabelas analiticas.
- **Power BI**: dashboard, KPIs e visualizacoes.
- **Excel/CSV**: fontes de dados da DRE.

## Modelo de dados

O modelo foi separado em dimensoes e fato:

- `dim_ano`: referencia temporal dos demonstrativos.
- `dim_dre`: contas da DRE, tipo e ordem de exibicao.
- `fato_dre`: valores financeiros por ano e conta da DRE.

Essa estrutura facilita comparacoes entre periodos e deixa o modelo mais adequado para consumo no Power BI.

## Estrutura do repositorio

| Caminho | Descricao |
| --- | --- |
| `src/dre_python.py` | Script Python principal para carregar os arquivos Excel no SQL Server. |
| `sql/schema_validacoes.sql` | Script SQL com criacao das tabelas e consultas de validacao. |
| `data/` | Arquivos Excel/CSV utilizados como fonte e base consolidada. |
| `powerbi/dre_pronta_sql_python.pbix` | Arquivo Power BI do dashboard. |
| `assets/` | Imagens usadas no README para demonstrar dashboard, modelagem e tabelas. |

## Preview

### Dashboard

![Dashboard DRE](assets/dashboard-dre.png)

### Modelagem no Power BI

![Modelagem Power BI](assets/modelagem-powerbi.png)

### Tabelas no SQL Server

![Tabelas SQL](assets/tabelas-sql.png)

## Como executar

1. Clone o repositorio:

```bash
git clone <url-do-repositorio>
cd <nome-do-repositorio>
```

2. Crie e ative um ambiente virtual Python:

```bash
python -m venv venv
venv\Scripts\activate
```

3. Instale as dependencias:

```bash
pip install -r requirements.txt
```

4. Crie o banco `dre_analytics` no SQL Server.

5. Execute o script SQL:

Execute o arquivo `sql/schema_validacoes.sql` no SQL Server Management Studio ou ferramenta equivalente.

6. Ajuste a conexao no arquivo Python, se necessario:

```python
SERVER=.\SQLEXPRESS;
DATABASE=dre_analytics;
Trusted_Connection=yes;
```

7. Execute a carga:

```bash
python src/dre_python.py
```

8. Abra o arquivo `.pbix` no Power BI Desktop e atualize a conexao com o SQL Server local.

## Consultas de validacao

O projeto inclui consultas para conferir quantidade de registros por ano e identificar possiveis duplicidades por conta da DRE:

```sql
SELECT 
    a.ano,
    COUNT(*) AS qtd_registros
FROM fato_dre f
JOIN dim_ano a ON f.id_ano = a.id_ano
GROUP BY a.ano;

SELECT 
    id_ano,
    id_conta_dre,
    COUNT(*) AS qtd
FROM fato_dre
GROUP BY id_ano, id_conta_dre
HAVING COUNT(*) > 1;
```

## O que este projeto demonstra

- Capacidade de transformar arquivos financeiros em dados estruturados.
- Entendimento de DRE e indicadores de negocio.
- Criacao de pipeline simples de ETL com Python.
- Modelagem de dados para BI.
- Uso de SQL para controle de qualidade dos dados.
- Entrega visual em Power BI orientada a analise executiva.

## Melhorias futuras

- Parametrizar a conexao com SQL Server por variaveis de ambiente.
- Criar script unico de criacao e carga das dimensoes.
- Adicionar testes de qualidade dos dados.
- Automatizar a atualizacao do dashboard.
- Documentar as medidas DAX utilizadas no Power BI.

## Autor

**Victor Hugo Nunes Correa**  
Projeto desenvolvido para portifolio em Analise de Dados, Engenharia de Dados e Business Intelligence.

Artigo no LinkedIn: [DRE Analitica da Magazine Luiza](https://www.linkedin.com/pulse/dre-anal%C3%ADtica-da-magazine-luiza-engenharia-de-dados-e-nunes-correa-nga7f/)
