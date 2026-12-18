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

## Demanda 005 — Fidelização e satisfação dos passageiros

### Insight 01 — Clientes fiéis em viagens corporativas apresentam maior satisfação

Os clientes fiéis que realizam viagens corporativas apresentam o maior percentual de satisfação entre os quatro perfis analisados, atingindo 70,62%.

Esse segmento também representa o maior volume de passageiros da base, com 66.114 registros.

### Insight 02 — Baixa satisfação entre clientes fiéis em viagens pessoais

Apesar da fidelização, os passageiros desse perfil apresentam apenas 10,10% de satisfação, enquanto 89,90% estão classificados como neutros ou insatisfeitos.

Esse segmento representa uma oportunidade de investigação e melhoria da experiência do passageiro.

### Insight 03 — Diferenças de satisfação nas viagens corporativas

Entre os passageiros que realizam viagens corporativas, os clientes fiéis apresentam 70,62% de satisfação, enquanto os clientes não fiéis apresentam 24,04%.

A diferença corresponde a 46,58 pontos percentuais, indicando uma associação entre o tipo de cliente e a satisfação nesse segmento.

### Insight 04 — A fidelização isoladamente não garante satisfação

Os resultados demonstram que a satisfação varia conforme a combinação entre o tipo de cliente e a finalidade da viagem.

Portanto, analisar a fidelização isoladamente pode ocultar diferenças relevantes entre os perfis de passageiros.

### Insight 05 — Características dos clientes fiéis em viagens corporativas

Os clientes fiéis em viagens corporativas representam o único perfil com idade média superior a 40 anos, apresentando uma média de 43,31 anos.

Esse segmento também concentra:

- 66.114 passageiros.
- 70,62% de satisfação.
- Distância média de voo de 1.602,15.

Esses indicadores contribuem para a caracterização do segmento com maior satisfação e volume de passageiros da base.

Entretanto, não é possível afirmar que a idade ou a distância percorrida sejam responsáveis pelo maior percentual de satisfação.

### Insight 06 — Diferenças nas características dos perfis de passageiros

Os clientes fiéis em viagens corporativas apresentam a maior idade média (43,31 anos) e a maior distância média de voo (1.602,15) entre os quatro perfis analisados.

Em contrapartida, os clientes não fiéis em viagens corporativas apresentam a menor idade média (30,27 anos) e a menor distância média de voo (713,13).

Essas diferenças demonstram a importância da segmentação dos passageiros para compreender as características de cada público.

Os resultados são descritivos e não permitem concluir que a idade ou a distância dos voos determinem a fidelização ou a satisfação dos passageiros.

### Limitações da análise

O segmento de clientes não fiéis em viagens pessoais possui apenas 201 registros, apresentando um volume consideravelmente inferior aos demais grupos.

Os resultados representam associações descritivas e não permitem estabelecer relações de causalidade.

### Recomendações de negócio

- Investigar os fatores associados à baixa satisfação dos clientes fiéis em viagens pessoais.
- Identificar características positivas da experiência dos clientes fiéis em viagens corporativas.
- Desenvolver estratégias de melhoria segmentadas por tipo de cliente e finalidade da viagem.


## Demanda 006 — Insights sobre Wi-Fi e satisfação dos passageiros

### Insight 01 — Avaliação geral do Wi-Fi

A avaliação média do serviço de Wi-Fi foi de 2,81 em uma escala de 1 a 5, desconsiderando as notas zero.

O resultado indica uma oportunidade de investigação e melhoria do serviço.

### Insight 02 — Diferenças entre as classes

A classe Business apresentou a maior avaliação média do Wi-Fi (2,89), seguida pela Eco Plus (2,83) e pela Eco (2,73).

A classe Eco foi a única identificada abaixo da média geral da companhia.

### Insight 03 — Avaliações negativas do Wi-Fi

A categoria Ruim apresentou a maior quantidade de passageiros, totalizando 54.648 registros.

Esse grupo representa aproximadamente 42,08% da base completa.

### Insight 04 — Wi-Fi e satisfação geral

Os passageiros que classificaram o Wi-Fi como Bom apresentaram um percentual de satisfação geral de 74,36%.

Entre os passageiros que classificaram o serviço como Ruim, o percentual de satisfação foi de 28,03%.

A diferença observada foi de 46,33 pontos percentuais, indicando uma associação entre a avaliação do Wi-Fi e a satisfação geral.

### Insight 05 — Avaliações regulares

A categoria Regular apresentou um percentual de satisfação de 25,18%, inferior aos 28,03% registrados na categoria Ruim.

Esse comportamento demonstra que a satisfação geral não aumenta necessariamente de maneira progressiva entre todas as categorias de avaliação do Wi-Fi.

Outras características dos passageiros e dos serviços oferecidos podem estar associadas a esse resultado.

### Insight 06 — Comportamento das notas zero

Dos 3.916 passageiros com avaliações iguais a zero, 3.906 estavam satisfeitos, representando 99,74% desse grupo.

Esse comportamento merece investigação adicional, pois o significado da nota zero ainda não foi confirmado.

### Recomendações

- Investigar a qualidade do Wi-Fi na classe Eco.
- Avaliar possíveis melhorias no serviço de conectividade.
- Investigar o significado das avaliações iguais a zero.
- Analisar conjuntamente outros serviços e características dos passageiros.

### Limitações da análise

Os resultados demonstram associações descritivas entre as avaliações do Wi-Fi e a satisfação geral, não permitindo estabelecer relações de causa e efeito.

## Demanda 007 — Insights sobre o ranking dos serviços

### Principais descobertas

O serviço durante o voo apresentou a maior média de avaliação (3,64), seguido pela gestão de bagagens (3,63) e pelo conforto dos assentos (3,44).

O Wi-Fi a bordo apresentou a menor média (2,73), seguido pela alimentação e bebidas (3,20) e pela limpeza (3,29).

### Análise complementar das avaliações iguais a zero

O Wi-Fi apresentou 3.916 avaliações iguais a zero, aproximadamente 3,02% dos registros.

Ao desconsiderar os zeros, sua média passou de 2,73 para 2,81, permanecendo como o serviço com a menor avaliação média.

O espaço para as pernas apresentou uma alteração de 3,35 para 3,37, enquanto alimentação e bebidas passou de 3,20 para 3,21.

A exclusão dos zeros não modificou a composição dos três melhores e dos três piores serviços.

### Recomendações de negócio

- Priorizar a investigação da qualidade do Wi-Fi a bordo.
- Investigar oportunidades de melhoria na alimentação e na limpeza.
- Preservar e monitorar a qualidade dos serviços mais bem avaliados.
- Investigar a relação entre as avaliações dos serviços e a satisfação geral dos passageiros.

### Limitações

O significado das avaliações iguais a zero não foi confirmado. Por esse motivo, elas foram mantidas no ranking principal.

O ranking representa médias descritivas e não comprova uma relação causal entre a qualidade dos serviços e a satisfação dos passageiros.

## Demanda 009 — Relação entre serviços e satisfação dos passageiros

### Principais insights

O entretenimento a bordo apresentou a maior diferença entre as médias de avaliação dos passageiros satisfeitos e dos passageiros neutros ou insatisfeitos, com uma diferença de 1,07 ponto.

O conforto dos assentos ocupou a segunda posição, apresentando uma diferença de 0,93 ponto.

O atendimento a bordo ocupou a terceira posição, com uma diferença de 0,84 ponto.

Todos os dez serviços analisados apresentaram médias superiores entre os passageiros satisfeitos.

Embora o Wi-Fi a bordo tenha apresentado a menor média geral na análise anterior, ocupou a sexta posição no ranking de diferenças entre os grupos, com aproximadamente 0,76 ponto.

Esse resultado demonstra que os serviços com as menores avaliações gerais não são necessariamente aqueles com as maiores diferenças de avaliação entre os grupos de satisfação.

### Recomendações de negócio

- Investigar a experiência dos passageiros com o entretenimento a bordo.
- Avaliar oportunidades de melhoria no conforto dos assentos.
- Investigar a qualidade do atendimento a bordo.
- Complementar a análise com segmentações por classe e perfil dos passageiros.

### Limitações

A análise é descritiva e identifica diferenças de avaliação entre os grupos, não sendo suficiente para estabelecer relações de causa e efeito.

As avaliações iguais a zero foram mantidas, pois seu significado ainda não foi confirmado.

## Demanda 010 — Ranking de serviços por classe de viagem

### Principais insights

O Wi-Fi a bordo apresentou a menor média de avaliação nas três classes de viagem, indicando uma oportunidade de investigação transversal à companhia aérea.

A classe Eco apresentou a menor avaliação média do Wi-Fi, com 2,67 pontos, seguida pela Eco Plus, com 2,76, e Business, com 2,78.

Na classe Business, alimentação e bebidas e limpeza completaram o ranking dos três serviços com as menores avaliações.

Na classe Eco, espaço para as pernas e alimentação e bebidas foram os outros serviços com as menores médias.

Na classe Eco Plus, atendimento no check-in e atendimento a bordo completaram o ranking.

A alimentação e bebidas apareceu entre os três serviços com menores avaliações em duas das três classes.

Os resultados indicam que, além de oportunidades de investigação comuns às classes, existem necessidades específicas em cada segmento de passageiros.

### Recomendações de negócio

- Investigar a qualidade e a disponibilidade do Wi-Fi a bordo em todas as classes.
- Avaliar a alimentação e bebidas nas classes Business e Eco.
- Investigar a percepção do espaço para as pernas na classe Eco.
- Avaliar os processos de atendimento no check-in e a bordo na classe Eco Plus.
- Investigar a percepção de limpeza na classe Business.

### Limitações

A análise é descritiva e não estabelece relações de causa e efeito.

As avaliações iguais a zero foram mantidas, pois seu significado ainda não foi confirmado.

O ranking representa posições relativas dentro de cada classe e não determina, isoladamente, a prioridade de investimento ou o impacto financeiro de cada serviço.

## 11. Relação entre atrasos e satisfação dos passageiros

### Principais descobertas

- Passageiros sem atraso apresentam a maior taxa de satisfação (47,41%).
- Passageiros com atraso crítico apresentam a menor taxa de satisfação (35,57%).
- Existe uma diferença de 11,84 pontos percentuais entre essas duas categorias.
- A satisfação tende a diminuir conforme a gravidade do atraso aumenta, embora essa redução não seja uniforme.
- Mesmo entre passageiros sem atraso, 52,59% estão neutros ou insatisfeitos, indicando que outros fatores também devem ser investigados.

### Recomendação de negócio

Investigar oportunidades de redução dos atrasos e melhorar a experiência dos passageiros durante ocorrências operacionais.

Recomenda-se também analisar conjuntamente os atrasos, as classes de viagem e a qualidade dos serviços oferecidos.

### Limitação da análise

Os resultados demonstram uma associação descritiva entre atrasos e satisfação, mas não estabelecem uma relação de causalidade.

## Demanda 012 — Relação entre distância do voo e satisfação dos passageiros

### Principais insights

**1. Voos de maior distância apresentam maiores taxas de satisfação**

A faixa Muito Longa apresentou a maior taxa de satisfação (77,35%), seguida pela faixa Longa (64,96%) e pela faixa Média (46,09%).

Os resultados indicam uma associação positiva entre maiores distâncias e satisfação dos passageiros, embora essa relação não seja estritamente crescente em todas as faixas.

**2. Voos de curta distância apresentam menores taxas de satisfação**

A faixa Curta apresentou a menor taxa de satisfação (32,49%), seguida pela faixa Muito Curta (33,56%).

A diferença entre a maior e a menor taxa de satisfação foi de 44,86 pontos percentuais.

**3. Concentração de passageiros nas faixas de menor distância**

As faixas Muito Curta e Curta concentram 75.103 passageiros, representando aproximadamente 57,82% da base analisada.

Além de concentrarem a maior parte dos passageiros, essas categorias apresentam as menores taxas de satisfação.

### Recomendações de negócio

- Priorizar a investigação dos fatores associados à baixa satisfação nos voos de menor distância.
- Avaliar a satisfação por distância considerando também a classe de viagem.
- Investigar a influência dos serviços oferecidos, do tipo de viagem e dos atrasos sobre a satisfação.
- Identificar características dos voos de maior distância que possam contribuir para uma melhor experiência dos passageiros.

### Conclusão

A distância do voo apresenta associação com a satisfação dos passageiros. As faixas de maior distância registraram melhores indicadores, enquanto as faixas de menor distância concentraram maior volume de passageiros e menores taxas de satisfação.

Entretanto, os resultados são descritivos e não permitem estabelecer uma relação de causalidade. Análises complementares são necessárias para identificar possíveis fatores explicativos.

As faixas utilizadas foram definidas para fins exploratórios, e a unidade de medida da distância ainda não foi confirmada.

## Demanda 013 — Insights sobre faixa etária e satisfação

### 1. A classe Business apresenta maior satisfação em todas as faixas etárias

A classe Business registrou taxas de satisfação superiores às classes Eco e Eco Plus em todas as faixas etárias analisadas.

Esse resultado indica uma associação entre a classe de viagem e a satisfação dos passageiros, independentemente da faixa etária considerada na comparação descritiva.

### 2. Adultos de meia-idade apresentam elevados níveis relativos de satisfação

Os passageiros entre 45 e 59 anos lideraram os rankings de satisfação nas classes Business e Eco, com taxas de 80,51% e 22,75%, respectivamente.

Na classe Eco Plus, os adultos entre 30 e 44 anos ocuparam a primeira posição, com 29,55% de satisfação.

### 3. Crianças apresentam as menores taxas de satisfação

A faixa etária de crianças ocupou a última posição do ranking nas três classes:

- Business: 32,08%.
- Eco: 10,66%.
- Eco Plus: 9,17%.

Esse padrão representa uma oportunidade para investigar a experiência de viagem dos passageiros mais jovens e das famílias.

### 4. Diferença expressiva entre os perfis analisados

A maior taxa de satisfação foi registrada entre adultos de meia-idade da classe Business (80,51%), enquanto a menor foi observada entre crianças da classe Eco Plus (9,17%).

A diferença entre esses dois perfis corresponde a 71,34 pontos percentuais.

### 5. Oportunidades de investigação

- Investigar os serviços mais associados à satisfação em cada faixa etária.
- Avaliar a experiência de passageiros jovens e famílias.
- Identificar possíveis fatores relacionados à baixa satisfação nas classes Eco e Eco Plus.
- Analisar conjuntamente idade, classe, motivo da viagem e avaliações dos serviços.

### Limitações da análise

Os resultados representam associações descritivas e não permitem estabelecer relações de causalidade.

As faixas etárias foram definidas para fins exploratórios. Também é necessário considerar as diferenças no tamanho dos grupos e investigar possíveis fatores de confusão antes de recomendar intervenções específicas.

## Demanda 014 — Fidelidade e tipo de viagem

### Insight 1 — Maior satisfação entre clientes fiéis em viagens de negócios

Os clientes fiéis que realizam viagens de negócios apresentaram a maior taxa de satisfação entre os perfis analisados, atingindo 70,62%.

Em comparação, os clientes não fiéis desse mesmo tipo de viagem apresentaram uma taxa de 24,04%, representando uma diferença de 46,58 pontos percentuais.

### Insight 2 — Baixa satisfação em viagens pessoais

Os dois perfis de clientes que realizam viagens pessoais apresentaram baixas taxas de satisfação:

- Clientes fiéis: 10,10%.
- Clientes não fiéis: 15,92%.

Nesse segmento, os clientes fiéis apresentaram uma taxa de satisfação 5,82 pontos percentuais inferior à dos clientes não fiéis.

### Insight 3 — Diferenças entre os perfis de passageiros

A associação entre fidelidade e satisfação não apresenta o mesmo comportamento nos dois tipos de viagem.

Enquanto os clientes fiéis apresentam maior satisfação nas viagens de negócios, o comportamento observado é inverso nas viagens pessoais.

### Limitações da análise

O grupo de clientes não fiéis em viagens pessoais possui apenas 201 registros, enquanto o grupo de clientes fiéis possui 39.986 registros.

Essa diferença no tamanho dos grupos exige cautela na interpretação dos resultados.

A análise é descritiva e não permite estabelecer uma relação causal entre fidelidade, tipo de viagem e satisfação. Outras variáveis, como classe de viagem e qualidade dos serviços, podem contribuir para as diferenças observadas.

### Recomendações

- Investigar os fatores associados à baixa satisfação nas viagens pessoais.
- Avaliar os serviços oferecidos aos clientes não fiéis em viagens de negócios.
- Analisar conjuntamente fidelidade, tipo de viagem e classe para identificar possíveis fatores associados à satisfação.

## Demanda 015 — Insights sobre satisfação por perfil

### Principais descobertas

- Os clientes fiéis apresentaram maior satisfação em cinco das seis combinações de classe e tipo de viagem.
- O perfil Business, Business travel e Loyal Customer apresentou a maior taxa de satisfação, com 77,96%.
- A maior diferença favorável aos clientes fiéis ocorreu na classe Eco Plus em viagens de negócios, com 38,39 pontos percentuais.
- Na classe Eco em viagens pessoais, os clientes não fiéis apresentaram satisfação superior à dos clientes fiéis, com uma diferença de 7,23 pontos percentuais.
- Os clientes não fiéis em viagens pessoais nas classes Business e Eco Plus apresentaram satisfação de 0%.

### Recomendações de negócio

- Investigar os fatores associados à baixa satisfação dos passageiros em viagens pessoais.
- Avaliar as diferenças de experiência entre clientes fiéis e não fiéis.
- Investigar os serviços que podem estar associados às diferenças de satisfação entre os perfis.

### Limitações da análise

Alguns grupos apresentam poucos passageiros, especialmente clientes não fiéis em viagens pessoais nas classes Business (13 passageiros) e Eco Plus (4 passageiros).

Esses resultados devem ser interpretados com cautela. A análise identifica associações descritivas, não relações de causalidade.