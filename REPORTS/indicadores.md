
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
