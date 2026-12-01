# Airline Passenger Satisfaction Analysis

## Sobre o projeto

Este projeto tem como objetivo analisar a satisfação dos passageiros de uma companhia aérea, identificando padrões de comportamento, avaliando a qualidade dos serviços prestados e investigando fatores associados à satisfação dos clientes.

O projeto simula a rotina de um Analista de Dados em uma companhia aérea, desde a preparação e validação dos dados até a elaboração de consultas SQL e geração de insights para apoiar decisões de negócio.


## Objetivos

- Identificar o perfil dos passageiros.
- Analisar os níveis de satisfação dos clientes.
- Avaliar a qualidade dos serviços oferecidos.
- Investigar a relação entre atrasos e satisfação.
- Comparar a satisfação entre diferentes classes de viagem.
- Identificar oportunidades de melhoria na experiência dos passageiros.
- Desenvolver indicadores para apoiar decisões estratégicas.

## Tecnologias utilizadas

- Python
- Pandas
- SQL
- SQLite
- Visual Studio Code
- Git e GitHub

## Sobre o dataset

O conjunto de dados foi obtido no Kaggle e contém informações provenientes de uma pesquisa de satisfação de passageiros de companhias aéreas.

| Indicador | Quantidade |
|---|---:|
| Registros do train.csv | 103.904 |
| Registros do test.csv | 25.976 |
| Total de registros | 129.880 |
| Colunas originais | 25 |
| Colunas após tratamento | 24 |
| IDs duplicados | 0 |
| Valores ausentes preservados | 393 |

## Preparação e tratamento dos dados

O processo de preparação foi realizado utilizando Python e pandas, contemplando as seguintes etapas:

- Importação dos arquivos CSV.
- Exploração inicial dos dados.
- Identificação dos tipos de dados.
- Identificação e investigação de valores ausentes.
- Verificação de registros duplicados.
- Validação da unicidade dos identificadores.
- Unificação dos datasets.
- Remoção de coluna de índice desnecessária.
- Padronização dos nomes das colunas utilizando snake_case.
- Validação das variáveis categóricas.
- Verificação da consistência dos valores numéricos.
- Exportação do dataset tratado.

### Decisões de tratamento

Os 393 valores ausentes identificados na variável de atraso na chegada foram preservados, evitando a perda de informações relevantes para outras análises.

Os valores extremos de atraso também foram mantidos, pois não foram identificadas evidências suficientes para classificá-los como erros.

Nenhum registro foi excluído durante o tratamento.

## Banco de dados

Após a preparação dos dados, foi criado um banco SQLite para centralizar as informações e permitir a realização de consultas SQL.

| Informação | Descrição |
|---|---|
| Banco de dados | airline.db |
| Tabela | passenger_satisfaction |
| Registros | 129.880 |
| Colunas | 24 |
| Identificador único | id |

Foi criado um índice único na coluna id para garantir a unicidade dos identificadores não nulos.

## Fluxo do projeto

CSV bruto → Python e Pandas → Limpeza e validação → CSV tratado → SQLite → Consultas SQL → Insights de negócio

## Estrutura do projeto

```text
airline-passenger-satisfaction-analysis/
│
├── DATA/
│   ├── RAW/
│   └── PROCESSED/
│
├── DATABASE/
│   └── airline.db
│
├── REPORTS/
│
├── SQL/
│   └── 01_analise_exploratoria.sql
│
├── SRC/
│   ├── 01_exploracao.py
│   └── 02_database.py
│
├── .gitignore
└── README.md
```

Os arquivos CSV e o banco de dados são mantidos localmente e não estão incluídos no versionamento.

## Reprodução do projeto

1. Obter os arquivos train.csv e test.csv do dataset original.
2. Criar as pastas DATA/RAW, DATA/PROCESSED e DATABASE.
3. Inserir os arquivos originais na pasta DATA/RAW.
4. Instalar a biblioteca pandas.
5. Executar o script 01_exploracao.py a partir da pasta SRC.
6. Executar o script 02_database.py a partir da pasta SRC.
7. Conectar ao banco SQLite e executar as consultas disponíveis na pasta SQL.


## Competências desenvolvidas

- Manipulação e tratamento de dados.
- Qualidade e integridade dos dados.
- Integração entre Python e bancos de dados.
- Organização de projetos de análise de dados.
- Versionamento de código.
- Raciocínio analítico e resolução de problemas de negócio.

## Fonte dos dados

Dataset de satisfação de passageiros de companhias aéreas disponibilizado no Kaggle, derivado do conjunto de dados de John D.

Referência original: [Customer Satisfaction — Kaggle](https://www.kaggle.com/johndddddd/customer-satisfaction).

## Considerações finais

Este projeto faz parte do meu desenvolvimento profissional na área de Análise de Dados, com foco na aplicação prática de Python, SQL, qualidade de dados e resolução de problemas de negócio.