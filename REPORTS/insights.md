# Insights e Recomendações de Negócio

## Demanda 001 — Satisfação dos passageiros

### Principais insights

- Apenas 43,45% dos passageiros estão classificados como satisfeitos, correspondendo a 56.428 registros.
- A categoria de passageiros neutros ou insatisfeitos representa 56,55% da base, correspondendo a 73.452 registros.
- Existe uma diferença de 13,10 pontos percentuais entre as duas categorias.
- A quantidade de passageiros neutros ou insatisfeitos supera a de satisfeitos em 17.024 registros.

### Impactos potenciais para o negócio

Caso esse cenário persista, a companhia aérea poderá enfrentar:

- Perda de fidelidade dos clientes.
- Migração de passageiros para companhias concorrentes.
- Dificuldades na retenção de clientes.
- Possível redução de receita.

Esses impactos representam hipóteses de negócio e não consequências comprovadas pela análise atual.

### Recomendações de negócio

- Aprofundar a análise das variáveis relacionadas à experiência dos passageiros.
- Identificar possíveis fatores associados à satisfação dos clientes.
- Separar as categorias de passageiros neutros e insatisfeitos em futuras coletas de dados, permitindo uma análise mais precisa.

### Limitações da análise

A variável `satisfaction` apresenta duas categorias:

- `satisfied`
- `neutral or dissatisfied`

A segunda categoria reúne passageiros neutros e insatisfeitos, impossibilitando identificar separadamente a quantidade de passageiros efetivamente insatisfeitos.

A análise descritiva também não permite determinar as causas da satisfação ou insatisfação dos passageiros.

### Próximas investigações

- Comparar a satisfação entre as classes de viagem.
- Investigar a associação entre atrasos e satisfação.
- Analisar a satisfação de acordo com a distância dos voos.
- Investigar a qualidade dos serviços oferecidos.
- Identificar diferenças de satisfação entre perfis de clientes.

### Conclusão

A distribuição da satisfação representa um ponto de atenção para a companhia aérea. Investigações complementares são necessárias para identificar oportunidades de melhoria na experiência dos passageiros e apoiar a tomada de decisão.

---

## Demanda 002 — Satisfação por classe de viagem

### Principais insights

- A classe Business apresenta o maior percentual de satisfação, com 69,44%.
- A classe Eco apresenta o menor percentual de satisfação, com 18,77%.
- A classe Eco Plus apresenta um percentual de satisfação de 24,64%.
- Existe uma diferença de 50,67 pontos percentuais entre os percentuais de satisfação das classes Business e Eco.
- A classe Eco concentra 47.366 passageiros neutros ou insatisfeitos, representando 81,23% dos passageiros dessa classe.

### Impactos potenciais para o negócio

As diferenças observadas entre as classes podem indicar oportunidades de melhoria na experiência dos passageiros, especialmente na classe econômica.

Possíveis consequências a serem investigadas incluem:

- Dificuldades na retenção de passageiros da classe Eco.
- Redução da fidelidade dos clientes.
- Diferenças na percepção da qualidade dos serviços entre as classes.

Essas possibilidades representam hipóteses que ainda precisam ser validadas.

### Recomendações de negócio

- Priorizar a investigação da experiência dos passageiros da classe Eco, considerando seu menor percentual de satisfação e a elevada quantidade absoluta de passageiros neutros ou insatisfeitos.
- Comparar as avaliações dos serviços oferecidos nas diferentes classes.
- Investigar quais características da experiência dos passageiros estão associadas às diferenças observadas.

### Limitações da análise

- A categoria `neutral or dissatisfied` não permite distinguir passageiros neutros de insatisfeitos.
- Os resultados não permitem estabelecer relações de causalidade entre a classe de viagem e a satisfação dos passageiros.
- Outras características dos passageiros e dos voos podem estar associadas às diferenças observadas.

### Próximas investigações

- Conforto dos assentos.
- Qualidade do serviço de bordo.
- Atrasos dos voos.
- Limpeza da aeronave.
- Distância percorrida.
- Qualidade da alimentação e das bebidas.

### Conclusão

A análise identificou diferenças expressivas nos percentuais de satisfação entre as classes de viagem.

A classe Eco representa uma prioridade para investigações complementares, tanto pelo percentual de passageiros neutros ou insatisfeitos quanto pela quantidade absoluta de registros nessa categoria.

---

## Demanda 003 — Associação entre atrasos e satisfação

### Principais insights

- Passageiros sem atraso apresentam o maior percentual de satisfação entre as categorias com informação de atraso disponível, com 47,41%.
- Passageiros com atrasos leves apresentam um percentual de satisfação de 41,19%.
- Passageiros com atrasos críticos apresentam o menor percentual de satisfação, com 35,57%.
- Existe uma diferença de 11,84 pontos percentuais entre os passageiros sem atraso e aqueles com atrasos críticos.
- A partir dos atrasos moderados, os percentuais de satisfação apresentam pouca variação, permanecendo entre 35,57% e 36,05%.
- Mesmo entre os passageiros sem atraso, 52,59% estão classificados como neutros ou insatisfeitos, correspondendo a 38.263 registros.
- A categoria de atraso crítico apresenta a maior proporção de passageiros neutros ou insatisfeitos, enquanto a categoria sem atraso apresenta a maior quantidade absoluta.

### Impactos potenciais para o negócio

Os resultados indicam uma associação entre os atrasos de chegada e a satisfação dos passageiros.

Entretanto, a pontualidade não explica isoladamente toda a distribuição da satisfação observada.

Investimentos direcionados exclusivamente à redução dos atrasos podem não ser suficientes para solucionar todos os problemas relacionados à experiência dos passageiros.

Essa possibilidade deverá ser investigada em análises complementares.

### Recomendações de negócio

- Monitorar os indicadores de satisfação por categoria de atraso.
- Investigar oportunidades de melhoria na pontualidade dos voos.
- Priorizar uma investigação complementar dos passageiros sem atraso, considerando os 38.263 registros classificados como neutros ou insatisfeitos.
- Investigar outros fatores relacionados à experiência dos passageiros antes de direcionar investimentos exclusivamente à pontualidade.

### Limitações da análise

- A associação entre atrasos e satisfação não comprova causalidade.
- A categoria `neutral or dissatisfied` não permite distinguir passageiros neutros de insatisfeitos.
- Os 393 registros com informações de atraso ausentes foram preservados em uma categoria separada.
- Os intervalos de atraso foram definidos para fins analíticos e não representam uma classificação oficial do setor aéreo.
- Outras variáveis podem estar associadas à satisfação dos passageiros.
- A análise não controla simultaneamente outros fatores, como classe de viagem, distância e qualidade dos serviços.

### Próximas investigações

- Associação entre conforto dos assentos e satisfação.
- Qualidade do serviço de bordo.
- Qualidade do serviço de bagagens.
- Limpeza da aeronave.
- Qualidade da alimentação e das bebidas.
- Qualidade do serviço de Wi-Fi.
- Associação entre atrasos, classe de viagem e satisfação.
- Diferenças de satisfação entre passageiros de voos de curta e longa distância.

### Conclusão

A análise identificou uma tendência geral de redução do percentual de satisfação conforme a gravidade dos atrasos aumenta, seguida de uma relativa estabilidade a partir dos atrasos moderados.

Entretanto, a elevada quantidade de passageiros neutros ou insatisfeitos entre aqueles que não tiveram atrasos reforça a necessidade de investigar outras características da experiência dos clientes.

Os resultados fornecem uma base para futuras investigações e para o planejamento de possíveis melhorias operacionais e de serviços.


---

## Demanda 004 — Conforto dos assentos e satisfação

### Contexto

A análise busca identificar a associação entre o conforto
dos assentos e a satisfação dos passageiros, considerando
apenas aqueles que não apresentaram atraso na chegada.

### Principais insights

#### 1. Maior satisfação entre passageiros com notas elevadas

Os passageiros que atribuíram nota 5 ao conforto dos assentos
apresentaram o maior percentual de satisfação, com 67,43%,
seguidos pelos passageiros que atribuíram nota 4, com 59,25%.

#### 2. Predominância de passageiros neutros ou insatisfeitos
nas notas inferiores

As notas 1, 2 e 3 apresentaram percentuais superiores a 70%
de passageiros neutros ou insatisfeitos.

A nota 3 apresentou o maior percentual dessa categoria,
com 74,53%.

#### 3. Diferença significativa entre as notas 3 e 4

A satisfação passou de 25,47% na nota 3 para 59,25%
na nota 4, representando uma diferença de 33,78 pontos
percentuais.

Essa diferença indica uma associação relevante entre
avaliações mais elevadas de conforto e satisfação.

#### 4. Ausência de atraso não garante satisfação

Dos 72.753 passageiros sem atraso na chegada, 38.263
foram classificados como neutros ou insatisfeitos,
representando 52,59% do recorte analisado.

Esse resultado indica que a pontualidade, isoladamente,
não garante a satisfação dos passageiros.

### Recomendações de negócio

- Investigar os fatores relacionados às avaliações
  inferiores de conforto dos assentos.
- Analisar o conforto dos assentos por classe de viagem.
- Investigar outros serviços associados à satisfação.
- Avaliar possíveis oportunidades de melhoria na
  experiência dos passageiros.

### Limitações da análise

- Os resultados demonstram associação, não causalidade.
- A análise considera apenas passageiros sem atraso
  na chegada.
- A categoria neutral or dissatisfied reúne passageiros
  neutros e insatisfeitos.
- Outros fatores, como classe de viagem e serviços de bordo,
  podem estar associados aos resultados.

### Conclusão

O conforto dos assentos apresenta associação com a
satisfação dos passageiros, mesmo na ausência de atrasos
na chegada.

Passageiros que atribuíram notas 4 e 5 apresentaram
percentuais de satisfação consideravelmente superiores
aos passageiros que atribuíram notas 1, 2 e 3.
