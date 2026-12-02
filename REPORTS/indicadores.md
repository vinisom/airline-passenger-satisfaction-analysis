
# Indicadores de Desempenho

## Demanda 001 — Satisfação dos passageiros

### Objetivo

Identificar a distribuição dos passageiros por categoria de satisfação,
calculando a quantidade absoluta e o percentual correspondente.

### Fonte de dados

- Banco de dados: SQLite
- Tabela: passenger_satisfaction
- Total de registros: 129.880
- Variável analisada: satisfaction

### Resultados

| Categoria | Quantidade | Percentual |
|---|---:|---:|
| Neutros ou insatisfeitos | 73.452 | 56,55% |
| Satisfeitos | 56.428 | 43,45% |
| Total | 129.880 | 100% |

### Metodologia

- Contagem de passageiros utilizando COUNT().
- Agrupamento por categoria utilizando GROUP BY.
- Utilização de CTEs para organizar os cálculos.
- Combinação dos resultados utilizando CROSS JOIN.
- Cálculo da frequência relativa percentual.
- Arredondamento utilizando ROUND().

### Validação dos resultados

- Soma das frequências absolutas: 129.880.
- Soma das frequências relativas percentuais: 100%.
- Resultados consistentes com o total de registros.

### Consulta SQL

Arquivo: `SQL/02_analise_satisfacao.sql`

## Demanda 002 — Satisfação por classe de viagem

### Objetivo

Identificar o nível de satisfação dos passageiros em cada classe de viagem.

### Indicadores

| Classe | Total de passageiros | Satisfeitos | Neutros ou insatisfeitos | Taxa de satisfação |
|---|---:|---:|---:|---:|
| Business | 62.160 | 43.166 | 18.994 | 69,44% |
| Eco | 58.309 | 10.943 | 47.366 | 18,77% |
| Eco Plus | 9.411 | 2.319 | 7.092 | 24,64% |

### Metodologia

- Agrupamento dos passageiros por classe de viagem.
- Contagem dos passageiros por categoria de satisfação.
- Utilização de CTEs e INNER JOIN.
- Cálculo da frequência relativa dentro de cada classe.
- Arredondamento dos percentuais para duas casas decimais.
- Validação manual da distribuição percentual.

### Fórmula utilizada

Taxa de satisfação (%) = (Passageiros satisfeitos / Total de passageiros da classe) × 100

### Validação

A soma dos percentuais das categorias de satisfação corresponde a 100% dentro de cada classe de viagem.

Arquivo `SQL/02_analise_satisfacao_por_classe.sql`