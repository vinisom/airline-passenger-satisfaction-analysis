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


---

## Demanda 004 — Satisfação por conforto dos assentos

### Objetivo

Analisar a distribuição da satisfação dos passageiros de acordo
com a nota de conforto dos assentos, considerando exclusivamente
passageiros sem atraso na chegada.

### Critérios da análise

- Passageiros com `arrival_delay_in_minutes = 0`.
- Agrupamento pela coluna `seat_comfort`.
- Segmentação pela coluna `satisfaction`.
- Cálculo da frequência absoluta e relativa percentual.

### Indicadores gerais

| Indicador | Resultado |
|---|---:|
| Total de passageiros da base | 129.880 |
| Passageiros analisados | 72.753 |
| Notas de conforto no recorte | 5 |
| Categorias de satisfação | 2 |
| Valores nulos em seat_comfort na base | 0 |

### Distribuição da satisfação por conforto

| Nota de conforto | Total de passageiros | Satisfeitos | Neutros ou insatisfeitos | % Satisfeitos | % Neutros ou insatisfeitos |
|---:|---:|---:|---:|---:|---:|
| 1 | 8.281 | 2.235 | 6.046 | 26,99% | 73,01% |
| 2 | 9.910 | 2.620 | 7.290 | 26,44% | 73,56% |
| 3 | 12.601 | 3.210 | 9.391 | 25,47% | 74,53% |
| 4 | 22.839 | 13.531 | 9.308 | 59,25% | 40,75% |
| 5 | 19.122 | 12.894 | 6.228 | 67,43% | 32,57% |
| Total | 72.753 | 34.490 | 38.263 | 47,41% | 52,59% |

### Metodologia SQL

Foram utilizadas três CTEs:

- `total_por_conforto`: quantidade de passageiros por nota.
- `satisfacao_por_conforto`: quantidade de passageiros por nota
  e categoria de satisfação.
- `percentual_por_conforto`: consolidação dos resultados
  e cálculo dos percentuais.

### Validação dos resultados

- Ausência de valores nulos em `seat_comfort`.
- Soma dos percentuais igual a 100% em cada nota.
- Correspondência entre as contagens agrupadas e o total
  de passageiros sem atraso.
- A nota 0, presente na base original, não aparece no
  recorte analisado.

### Recursos SQL utilizados

- SELECT DISTINCT
- WHERE
- IS NULL
- COUNT()
- GROUP BY
- CTE (WITH)
- INNER JOIN
- ROUND()
- SUM()
- ORDER BY

### Script SQL

[05_analise_conforto_assentos.sql](../SQL/05_analise_conforto_assentos.sql)

## Demanda 005 — Fidelização e satisfação dos passageiros

### Objetivo

Analisar a satisfação dos passageiros considerando o tipo de cliente e a finalidade da viagem, identificando diferenças entre os quatro perfis de passageiros.

### Indicadores desenvolvidos

- Total de passageiros por perfil.
- Total de passageiros satisfeitos.
- Total de passageiros neutros ou insatisfeitos.
- Percentual de passageiros satisfeitos.
- Percentual de passageiros neutros ou insatisfeitos.
- Idade média, mínima e máxima.
- Distância média, mínima e máxima dos voos.
- Identificação dos perfis com idade média superior a 40 anos.

### Metodologia

Os passageiros foram segmentados utilizando as variáveis `customer_type` e `type_of_travel`.

Foram utilizadas CTEs e agregações condicionais para calcular os indicadores de satisfação, além de funções de estatística descritiva para caracterizar os perfis.

### Recursos SQL utilizados

- DISTINCT
- COUNT()
- CASE WHEN
- GROUP BY
- CTEs
- ROUND()
- AVG()
- MIN()
- MAX()
- HAVING
- SUM()

### Validação dos indicadores

Foram desenvolvidas consultas para verificar:

- A correspondência entre os totais segmentados e o total geral de 129.880 passageiros.
- A correspondência com os totais gerais de satisfação.
- A soma dos percentuais de satisfação dentro de cada perfil.

A conferência dos resultados numéricos permanece pendente.

### Análise descritiva — Perfis com idade média superior a 40 anos

A função HAVING foi utilizada para identificar os perfis de passageiros com idade média superior a 40 anos.

| Indicador | Resultado |
|---|---:|
| Tipo de cliente | Loyal Customer |
| Tipo de viagem | Business travel |
| Idade média | 43,31 anos |
| Idade mínima | 7 anos |
| Idade máxima | 85 anos |
| Distância média | 1.602,15 |
| Distância mínima | 31 |
| Distância máxima | 4.983 |

Dos quatro perfis analisados, somente os clientes fiéis em viagens corporativas atenderam ao critério estabelecido.

### Estatística descritiva por perfil de passageiro

| Tipo de cliente | Tipo de viagem | Idade média | Idade mínima | Idade máxima | Distância média | Distância mínima | Distância máxima |
|---|---|---:|---:|---:|---:|---:|---:|
| Loyal Customer | Business travel | 43,31 | 7 | 85 | 1.602,15 | 31 | 4.983 |
| Loyal Customer | Personal Travel | 38,41 | 7 | 70 | 792,58 | 31 | 4.983 |
| disloyal Customer | Business travel | 30,27 | 7 | 85 | 713,13 | 31 | 4.963 |
| disloyal Customer | Personal Travel | 39,80 | 7 | 70 | 829,16 | 89 | 2.704 |

Os indicadores foram calculados utilizando as funções AVG(), MIN(), MAX() e ROUND(), com agrupamento por tipo de cliente e finalidade da viagem.

A análise permitiu caracterizar os quatro perfis de passageiros considerando idade e distância dos voos.

A unidade de medida da distância não foi confirmada na documentação do dataset.

### Script SQL

`SQL/06_analise_fidelizacao_passageiros.sql`


## Demanda 006 — Análise do Wi-Fi e satisfação dos passageiros

### Objetivo

Avaliar o serviço de Wi-Fi durante os voos, comparar as avaliações entre as classes e investigar sua relação com a satisfação geral dos passageiros.

### Qualidade dos dados

| Indicador | Resultado |
|---|---:|
| Total de passageiros | 129.880 |
| Valores nulos | 0 |
| Notas iguais a zero | 3.916 |
| Percentual de notas zero | 3,02% |
| Avaliações de 1 a 5 | 125.964 |

### Avaliação média do Wi-Fi

| Indicador | Resultado |
|---|---:|
| Média desconsiderando notas zero | 2,81 |
| Menor nota após filtragem | 1 |
| Maior nota após filtragem | 5 |

### Avaliação média por classe

| Classe | Passageiros | Média Wi-Fi |
|---|---:|---:|
| Business | 59.670 | 2,89 |
| Eco Plus | 9.154 | 2,83 |
| Eco | 57.140 | 2,73 |

Foram desconsideradas as notas zero nesta comparação.

### Classificação das avaliações

| Nota | Categoria |
|---|---|
| 0 | Avaliação não classificada |
| 1 e 2 | Ruim |
| 3 | Regular |
| 4 e 5 | Bom |

### Satisfação por categoria de Wi-Fi

| Categoria | Total | Satisfeitos | Neutros ou insatisfeitos | % Satisfeitos | % Neutros ou insatisfeitos |
|---|---:|---:|---:|---:|---:|
| Ruim | 54.648 | 15.318 | 39.330 | 28,03% | 71,97% |
| Bom | 39.131 | 29.099 | 10.032 | 74,36% | 25,64% |
| Regular | 32.185 | 8.105 | 24.080 | 25,18% | 74,82% |
| Avaliação não classificada | 3.916 | 3.906 | 10 | 99,74% | 0,26% |

### Classes abaixo da média geral

| Classe | Média Wi-Fi | Média geral |
|---|---:|---:|
| Eco | 2,73 | 2,81 |

A identificação foi realizada dinamicamente por meio de uma subquery associada à cláusula HAVING.

### Validação dos indicadores

- Total de registros preservados: 129.880.
- Soma das contagens de satisfação consistente em todas as categorias.
- Soma dos percentuais igual a 100% em cada categoria.
- Nenhuma divergência identificada nas verificações realizadas.

### Limitações metodológicas

O significado da nota zero não foi confirmado na documentação do dataset. Esses registros foram preservados e analisados separadamente.

As categorias Ruim, Regular e Bom representam uma classificação analítica proposta para este projeto.

### Arquivo SQL

`SQL/07_analise_wifi_satisfacao.sql`

## Demanda 007 — Ranking dos serviços da companhia aérea

**Objetivo:** identificar os três serviços mais bem avaliados e os três serviços com as menores médias de avaliação.

**Base analisada:** 129.880 registros de passageiros e 10 serviços.

### TOP 3 — Melhores serviços

| Posição | Serviço | Média |
|---|---|---:|
| 1 | Serviço durante o voo | 3,64 |
| 2 | Gestão de bagagens | 3,63 |
| 3 | Conforto dos assentos | 3,44 |

### TOP 3 — Piores serviços

| Posição | Serviço | Média |
|---|---|---:|
| 1 | Wi-Fi a bordo | 2,73 |
| 2 | Alimentação e bebidas | 3,20 |
| 3 | Limpeza | 3,29 |

### Metodologia

- Cálculo das médias utilizando AVG().
- Transformação dos resultados em linhas utilizando UNION ALL.
- Organização das consultas utilizando CTEs.
- Construção dos rankings utilizando ROW_NUMBER().
- Critérios de desempate pelo nome do serviço.
- Arredondamento das médias somente na apresentação final.
- Manutenção das avaliações iguais a zero no ranking principal, devido à ausência de confirmação sobre seu significado.

**Arquivo SQL:** SQL/08_ranking_servicos.sql

## Demanda 009 — Relação entre serviços e satisfação dos passageiros

### Objetivo

Identificar os serviços que apresentam as maiores diferenças entre as médias de avaliação dos passageiros satisfeitos e dos passageiros neutros ou insatisfeitos.

### Base analisada

- Total de passageiros: 129.880
- Passageiros satisfeitos: 56.428
- Passageiros neutros ou insatisfeitos: 73.452
- Total de serviços analisados: 10

### Indicadores

| Ranking | Serviço | Média satisfeitos | Média neutros ou insatisfeitos | Diferença |
|---|---|---|---|---|
| 1 | Entretenimento a bordo | 3,96 | 2,89 | 1,07 |
| 2 | Conforto dos assentos | 3,97 | 3,04 | 0,93 |
| 3 | Atendimento a bordo | 3,86 | 3,02 | 0,84 |

### Metodologia

- Agregação condicional utilizando AVG() e CASE WHEN.
- Consolidação dos dez serviços utilizando UNION ALL.
- Organização da consulta em três CTEs.
- Cálculo da diferença entre as médias dos grupos.
- Classificação utilizando ROW_NUMBER().
- Desempate pelo nome do serviço.
- Seleção dos três primeiros colocados.
- Arredondamento realizado somente na apresentação final.
- Manutenção das avaliações iguais a zero.

### Arquivo SQL

`SQL/09_servicos_por_satisfacao.sql`

## Demanda 010 — Ranking de serviços por classe de viagem

### Objetivo

Identificar os três serviços com as menores médias de avaliação em cada classe de viagem.

### Base analisada

- Total de passageiros: 129.880
- Total de classes: 3
- Total de serviços analisados: 10
- Total de combinações entre serviços e classes: 30
- Total de registros no resultado final: 9

### Indicadores

| Classe | Serviço | Média | Ranking |
|---|---|---:|---:|
| Business | Wi-Fi a bordo | 2,78 | 1 |
| Business | Alimentação e bebidas | 3,33 | 2 |
| Business | Limpeza | 3,48 | 3 |
| Eco | Wi-Fi a bordo | 2,67 | 1 |
| Eco | Espaço para as pernas | 3,08 | 2 |
| Eco | Alimentação e bebidas | 3,09 | 3 |
| Eco Plus | Wi-Fi a bordo | 2,76 | 1 |
| Eco Plus | Atendimento no check-in | 3,01 | 2 |
| Eco Plus | Atendimento a bordo | 3,04 | 3 |

### Metodologia

- Cálculo das médias utilizando AVG().
- Agrupamento dos registros por classe utilizando GROUP BY.
- Consolidação dos dez serviços utilizando UNION ALL.
- Organização da consulta em duas CTEs.
- Construção de rankings independentes utilizando ROW_NUMBER() e PARTITION BY.
- Ordenação crescente das médias.
- Desempate pelo nome do serviço em ordem decrescente.
- Seleção dos três primeiros colocados de cada classe.
- Arredondamento realizado somente na apresentação final.
- Manutenção das avaliações iguais a zero.

### Arquivo SQL

`SQL/10_ranking_servicos_por_classe.sql`

## 11. Taxa de satisfação por faixa de atraso

**Objetivo:** identificar a relação entre o atraso na chegada e a satisfação dos passageiros.

| Faixa de atraso | Passageiros | Satisfeitos | Neutros ou insatisfeitos | Taxa de satisfação |
|---|---:|---:|---:|---:|
| Sem atraso | 72.753 | 34.490 | 38.263 | 47,41% |
| Atraso leve | 27.176 | 11.194 | 15.982 | 41,19% |
| Atraso moderado | 11.183 | 3.997 | 7.186 | 35,74% |
| Atraso elevado | 9.287 | 3.348 | 5.939 | 36,05% |
| Atraso crítico | 9.088 | 3.233 | 5.855 | 35,57% |

### Indicadores complementares

- Total de passageiros analisados: 129.487.
- Registros com atraso desconhecido: 393 (0,30%).
- Atraso médio: 15,09 minutos.
- Maior atraso registrado: 1.584 minutos.
- Diferença de satisfação entre passageiros sem atraso e com atraso crítico: 11,84 pontos percentuais.

### Metodologia

Os passageiros foram classificados em cinco faixas de atraso utilizando CASE WHEN. Os registros com atraso desconhecido foram preservados no banco, mas excluídos do cálculo das taxas por faixa.

As faixas de atraso foram definidas para fins analíticos deste projeto.

**Arquivo SQL:** `SQL/11_atrasos_e_satisfacao.sql`

## Demanda 012 — Satisfação por faixa de distância do voo

### Objetivo

Avaliar a relação entre a distância do voo e a satisfação dos passageiros, identificando as faixas com maiores e menores taxas de satisfação.

### Qualidade dos dados

| Indicador | Resultado |
|---|---:|
| Total de passageiros | 129.880 |
| Distâncias informadas | 129.880 |
| Distâncias ausentes | 0 |
| Percentual de ausentes | 0,00% |
| Menor distância | 31 |
| Maior distância | 4.983 |
| Distância média | 1.190,32 |
| Distâncias distintas | 3.821 |

### Ranking de satisfação por faixa de distância

| Ranking | Faixa | Passageiros | Satisfeitos | Neutros ou insatisfeitos | Taxa de satisfação | Taxa de insatisfação |
|---:|---|---:|---:|---:|---:|---:|
| 1 | Muito Longa | 10.313 | 7.977 | 2.336 | 77,35% | 22,65% |
| 2 | Longa | 16.554 | 10.753 | 5.801 | 64,96% | 35,04% |
| 3 | Média | 27.910 | 12.865 | 15.045 | 46,09% | 53,91% |
| 4 | Muito Curta | 40.276 | 13.517 | 26.759 | 33,56% | 66,44% |
| 5 | Curta | 34.827 | 11.316 | 23.511 | 32,49% | 67,51% |

### Principais indicadores

- Maior taxa de satisfação: 77,35% — Muito Longa.
- Menor taxa de satisfação: 32,49% — Curta.
- Diferença entre a maior e a menor taxa de satisfação: 44,86 pontos percentuais.
- Maior volume de passageiros: 40.276 — Muito Curta.
- Total de passageiros satisfeitos: 56.428.
- Total de passageiros neutros ou insatisfeitos: 73.452.

### Recursos SQL utilizados

- Funções de agregação: `COUNT`, `MIN`, `MAX` e `AVG`.
- `CASE WHEN` e `BETWEEN`.
- Agregação condicional.
- CTEs encadeadas.
- `GROUP BY` e `ORDER BY`.
- Cálculo de indicadores percentuais.
- Window Function: `ROW_NUMBER()`.

### Observações metodológicas

As faixas de distância foram definidas para fins exploratórios do projeto e não representam uma classificação oficial da aviação. A unidade de medida da distância ainda não foi confirmada.

A categoria de insatisfação inclui passageiros neutros, conforme a classificação original do dataset.

**Arquivo SQL:** `SQL/12_distancia_e_satisfacao.sql`

## Demanda 013 — Satisfação por faixa etária e classe

### Objetivo

Avaliar a satisfação dos passageiros considerando simultaneamente a faixa etária e a classe de viagem, identificando os perfis com maiores e menores taxas de satisfação.

### Indicadores gerais

- Total de passageiros analisados: 129.880
- Idade mínima: 7 anos
- Idade máxima: 85 anos
- Idade média: 39,43 anos
- Valores ausentes de idade: 0
- Faixas etárias: 6
- Classes de viagem: 3
- Combinações analisadas: 18

### Taxa de satisfação por faixa etária e classe

| Faixa etária | Business | Eco | Eco Plus |
|---|---:|---:|---:|
| Crianças | 32,08% | 10,66% | 9,17% |
| Adolescentes | 45,95% | 13,22% | 15,91% |
| Jovens Adultos | 60,73% | 17,86% | 23,50% |
| Adultos | 67,45% | 21,58% | 29,55% |
| Adultos de meia-idade | 80,51% | 22,75% | 29,14% |
| Idosos | 53,47% | 14,05% | 17,52% |

### Melhores e piores resultados por classe

| Classe | Maior satisfação | Taxa | Menor satisfação | Taxa |
|---|---|---:|---|---:|
| Business | Adultos de meia-idade | 80,51% | Crianças | 32,08% |
| Eco | Adultos de meia-idade | 22,75% | Crianças | 10,66% |
| Eco Plus | Adultos | 29,55% | Crianças | 9,17% |

### Metodologia

- Classificação etária utilizando CASE WHEN, com intervalos definidos para fins exploratórios.
- Encadeamento de três CTEs para classificação, agregação e cálculo dos indicadores.
- Agrupamento multidimensional por classe e faixa etária.
- Contagens condicionais de passageiros satisfeitos e neutros ou insatisfeitos.
- Cálculo das taxas percentuais de satisfação.
- Ranking independente por classe utilizando ROW_NUMBER() e PARTITION BY.

A análise é descritiva e não estabelece relações de causalidade entre idade, classe de viagem e satisfação.

**Arquivo SQL:** `SQL/13_faixa_etaria_e_satisfacao.sql`

## Demanda 014 — Satisfação por fidelidade e tipo de viagem

### Objetivo

Analisar a satisfação dos passageiros considerando a fidelidade do cliente e o tipo de viagem, identificando os perfis com maiores e menores taxas de satisfação.

### Indicadores gerais

| Indicador | Resultado |
|---|---:|
| Total de passageiros | 129.880 |
| Clientes fiéis | 106.100 |
| Clientes não fiéis | 23.780 |
| Viagens de negócios | 89.693 |
| Viagens pessoais | 40.187 |
| Valores ausentes em customer_type | 0 |
| Valores ausentes em type_of_travel | 0 |

### Satisfação por perfil

| Tipo de viagem | Perfil | Passageiros | Satisfeitos | Neutros ou insatisfeitos | Taxa de satisfação | Ranking |
|---|---|---:|---:|---:|---:|---:|
| Business | Fiel | 66.114 | 46.688 | 19.426 | 70,62% | 1 |
| Business | Não fiel | 23.579 | 5.668 | 17.911 | 24,04% | 2 |
| Personal | Não fiel | 201 | 32 | 169 | 15,92% | 1 |
| Personal | Fiel | 39.986 | 4.040 | 35.946 | 10,10% | 2 |

### Diferença de satisfação por fidelidade

| Tipo de viagem | Taxa dos fiéis | Taxa dos não fiéis | Diferença (p.p.) |
|---|---:|---:|---:|
| Business | 70,62% | 24,04% | +46,58 |
| Personal | 10,10% | 15,92% | -5,82 |

A diferença foi calculada subtraindo a taxa de satisfação dos clientes não fiéis da taxa dos clientes fiéis, utilizando as taxas arredondadas para duas casas decimais.

### Técnicas SQL utilizadas

- CTEs encadeadas.
- Agrupamento multidimensional.
- Contagens condicionais com CASE WHEN.
- Cálculo de taxas e pontos percentuais.
- ROW_NUMBER() e LAG().
- Agregação condicional com MAX() e CASE WHEN.
- Window Functions com PARTITION BY.

**Arquivo SQL:** `SQL/14_fidelidade_e_tipo_de_viagem.sql`

## Demanda 015 — Satisfação por classe, fidelidade e tipo de viagem

### Indicadores gerais

- Total de passageiros: 129.880.
- Total de satisfeitos: 56.428.
- Total de neutros ou insatisfeitos: 73.452.
- Total de perfis analisados: 12.
- Combinações de classe e tipo de viagem: 6.
- Valores ausentes nas variáveis analisadas: 0%.

### Comparação de satisfação por fidelidade

| Classe | Tipo de viagem | Clientes fiéis | Clientes não fiéis | Diferença (p.p.) |
|---|---|---:|---:|---:|
| Business | Business travel | 77,96% | 39,73% | +38,23 |
| Business | Personal Travel | 11,77% | 0,00% | +11,77 |
| Eco | Business travel | 47,62% | 14,37% | +33,25 |
| Eco | Personal Travel | 10,16% | 17,39% | -7,23 |
| Eco Plus | Business travel | 46,40% | 8,01% | +38,39 |
| Eco Plus | Personal Travel | 8,75% | 0,00% | +8,75 |

### Metodologia

A análise foi desenvolvida utilizando agrupamentos multidimensionais, contagens condicionais, CTEs, funções de janela e agregações condicionais.

A diferença em pontos percentuais foi calculada subtraindo a taxa de satisfação dos clientes não fiéis da taxa dos clientes fiéis, utilizando as taxas arredondadas para duas casas decimais.