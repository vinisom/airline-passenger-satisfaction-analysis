# Indicadores de Desempenho

## Demanda 001 — Satisfação dos passageiros

### Objetivo

Identificar a distribuição dos passageiros por categoria de satisfação, calculando a quantidade absoluta e a frequência relativa percentual.

### Fonte de dados

- Banco de dados: SQLite
- Tabela: `passenger_satisfaction`
- Total de registros: 129.880
- Variável analisada: `satisfaction`

### Indicadores

| Categoria | Quantidade | Percentual |
|---|---:|---:|
| Neutros ou insatisfeitos | 73.452 | 56,55% |
| Satisfeitos | 56.428 | 43,45% |
| **Total** | **129.880** | **100%** |

### Metodologia

- Contagem dos passageiros utilizando `COUNT()`.
- Agrupamento por categoria utilizando `GROUP BY`.
- Utilização de CTEs para organizar os cálculos.
- Combinação dos resultados utilizando `CROSS JOIN`.
- Cálculo da frequência relativa percentual.
- Arredondamento para duas casas decimais utilizando `ROUND()`.

### Fórmula utilizada

Percentual (%) = (Quantidade de passageiros da categoria / Total de passageiros) × 100

### Validação dos resultados

- Soma das frequências absolutas: 129.880.
- Soma das frequências relativas percentuais: 100%.
- Resultados consistentes com o total de registros.

### Consulta SQL

Arquivo: `SQL/02_analise_satisfacao.sql`

---

## Demanda 002 — Satisfação por classe de viagem

### Objetivo

Identificar e comparar os percentuais de satisfação dos passageiros em cada classe de viagem.

### Fonte de dados

- Banco de dados: SQLite
- Tabela: `passenger_satisfaction`
- Total de registros: 129.880
- Variáveis analisadas: `class` e `satisfaction`

### Indicadores

| Classe | Total de passageiros | Satisfeitos | Neutros ou insatisfeitos | % Satisfeitos | % Neutros ou insatisfeitos |
|---|---:|---:|---:|---:|---:|
| Business | 62.160 | 43.166 | 18.994 | 69,44% | 30,56% |
| Eco | 58.309 | 10.943 | 47.366 | 18,77% | 81,23% |
| Eco Plus | 9.411 | 2.319 | 7.092 | 24,64% | 75,36% |
| **Total** | **129.880** | **56.428** | **73.452** | **43,45%** | **56,55%** |

### Metodologia

- Agrupamento dos passageiros por classe de viagem.
- Contagem dos passageiros por categoria de satisfação utilizando `COUNT()`.
- Utilização de CTEs para organizar os cálculos.
- Relacionamento das CTEs utilizando `INNER JOIN`.
- Cálculo da frequência relativa percentual dentro de cada classe.
- Arredondamento para duas casas decimais utilizando `ROUND()`.

### Fórmula utilizada

Percentual de satisfação (%) = (Passageiros satisfeitos da classe / Total de passageiros da classe) × 100

### Validação dos resultados

- Total de passageiros: 129.880.
- Total de passageiros satisfeitos: 56.428.
- Total de passageiros neutros ou insatisfeitos: 73.452.
- Soma dos percentuais das categorias de satisfação: 100% dentro de cada classe.
- Resultados consistentes com os indicadores da demanda 001.

### Consulta SQL

Arquivo: `SQL/03_analise_satisfacao_por_classe.sql`

---

## Demanda 003 — Satisfação por categoria de atraso

### Objetivo

Investigar a associação entre os atrasos de chegada e a satisfação dos passageiros, identificando possíveis diferenças nos percentuais de satisfação conforme a gravidade dos atrasos.

### Fonte de dados

- Banco de dados: SQLite
- Tabela: `passenger_satisfaction`
- Total de registros: 129.880
- Variáveis analisadas: `arrival_delay_in_minutes` e `satisfaction`

### Classificação dos atrasos

| Categoria | Critério |
|---|---|
| Sem atraso | 0 minuto |
| Atraso leve | 1 a 15 minutos |
| Atraso moderado | 16 a 30 minutos |
| Atraso elevado | 31 a 60 minutos |
| Atraso crítico | Acima de 60 minutos |
| Informação indisponível | NULL |

Os intervalos foram definidos para fins analíticos e não representam uma classificação oficial do setor aéreo.

### Indicadores

| Categoria de atraso | Total de passageiros | Satisfeitos | Neutros ou insatisfeitos | % Satisfeitos | % Neutros ou insatisfeitos |
|---|---:|---:|---:|---:|---:|
| Sem atraso | 72.753 | 34.490 | 38.263 | 47,41% | 52,59% |
| Atraso leve | 27.176 | 11.194 | 15.982 | 41,19% | 58,81% |
| Atraso moderado | 11.183 | 3.997 | 7.186 | 35,74% | 64,26% |
| Atraso elevado | 9.287 | 3.348 | 5.939 | 36,05% | 63,95% |
| Atraso crítico | 9.088 | 3.233 | 5.855 | 35,57% | 64,43% |
| Informação indisponível | 393 | 166 | 227 | 42,24% | 57,76% |
| **Total** | **129.880** | **56.428** | **73.452** | **43,45%** | **56,55%** |

### Metodologia

- Exploração dos atrasos utilizando `MIN()`, `MAX()` e `AVG()`.
- Identificação dos valores ausentes utilizando `IS NULL`.
- Cálculo do percentual de valores ausentes utilizando CTEs e `CROSS JOIN`.
- Preservação dos registros com informações indisponíveis.
- Classificação dos atrasos utilizando `CASE WHEN` e `BETWEEN`.
- Agrupamento dos passageiros por categoria de atraso e satisfação.
- Contagem dos passageiros utilizando `COUNT()`.
- Organização dos cálculos utilizando CTEs.
- Relacionamento das CTEs utilizando `INNER JOIN`.
- Cálculo da frequência relativa percentual dentro de cada categoria.
- Arredondamento para duas casas decimais utilizando `ROUND()`.
- Validação dos percentuais utilizando `SUM()`.
- Verificação de valores negativos e fracionários utilizando operadores de comparação e `CAST()`.

### Fórmula utilizada

Percentual de satisfação (%) = (Passageiros satisfeitos da categoria de atraso / Total de passageiros da categoria de atraso) × 100

### Qualidade dos dados

| Indicador de qualidade | Resultado |
|---|---:|
| Total de registros | 129.880 |
| Registros com informação de atraso disponível | 129.487 |
| Registros com informação de atraso indisponível | 393 |
| Percentual de valores ausentes | 0,30% |
| Percentual de valores disponíveis | 99,70% |
| Valores negativos | 0 |
| Valores fracionários | 0 |

### Tratamento dos valores ausentes

Os 393 registros com valores ausentes na variável `arrival_delay_in_minutes` foram preservados e classificados como informação indisponível.

Essa decisão mantém a integridade da base analisada e evita a exclusão desnecessária de registros.

### Validação dos resultados

- Total de passageiros: 129.880.
- Total de passageiros satisfeitos: 56.428.
- Total de passageiros neutros ou insatisfeitos: 73.452.
- Total de categorias de atraso: 6.
- Total de combinações entre atraso e satisfação: 12.
- Soma dos percentuais de satisfação: 100% dentro de cada categoria.
- Ausência de valores negativos e fracionários.
- Resultados consistentes com os indicadores das demandas anteriores.

### Limitações

- A associação entre atrasos e satisfação não comprova causalidade.
- A categoria `neutral or dissatisfied` não permite distinguir passageiros neutros de passageiros insatisfeitos.
- Os intervalos de atraso representam critérios definidos especificamente para esta análise.

### Consulta SQL

Arquivo: `SQL/04_analise_atrasos_satisfacao.sql`