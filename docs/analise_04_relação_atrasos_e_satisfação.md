# Análise 04 — Relação entre Atrasos e Satisfação dos Clientes

## 1. Objetivo da análise

Esta análise tem como objetivo avaliar a relação entre o desempenho das entregas e a satisfação dos clientes do e-commerce Olist.

A partir do cruzamento das informações de pedidos e avaliações, busca-se identificar se os atrasos nas entregas estão associados a avaliações negativas, além de verificar como a duração do atraso pode influenciar a percepção dos consumidores.

A análise está dividida em três partes:

* Comparação das notas médias entre pedidos entregues no prazo e pedidos atrasados.
* Distribuição das avaliações positivas, intermediárias e negativas.
* Avaliação da satisfação conforme a duração do atraso.

## 2. Fonte de dados

Foram utilizadas as seguintes tabelas:

* `orders`: informações dos pedidos, datas de compra, entrega e prazo estimado.
* `order_reviews`: avaliações realizadas pelos clientes.

O relacionamento entre as tabelas foi realizado por meio da coluna `order_id`.

## 3. Critérios e metodologia

Para garantir consistência nos resultados, foram adotados os seguintes critérios:

* Considerados apenas pedidos com status `delivered`.
* Considerados pedidos com datas válidas de entrega e previsão de entrega.
* A situação da entrega foi classificada como:
  * **No prazo:** data efetiva de entrega menor ou igual à data estimada.
  * **Atrasado:** data efetiva de entrega posterior à data estimada.
* As avaliações foram consolidadas por pedido, utilizando a média das notas registradas em `order_reviews`.
* Foram consideradas avaliações:
  * **Negativas:** nota média menor ou igual a 2.
  * **Intermediárias:** nota média maior que 2 e menor que 4.
  * **Positivas:** nota média maior ou igual a 4.

Para a análise da duração dos atrasos, foi utilizada a diferença entre a data efetiva e a data estimada de entrega, considerando também frações de dia.

## 4. Exercício 01 — Nota média e classificação por pontualidade

### Objetivo

Comparar a satisfação dos clientes entre pedidos entregues dentro do prazo e pedidos entregues com atraso.

### Resultados

| Situação da entrega | Pedidos avaliados | Nota média | Avaliações negativas | % negativas | Avaliações positivas | % positivas |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Atrasado | 7.661 | 2,57 | 4.136 | 53,99% | 2.648 | 34,56% |
| No prazo | 88.163 | 4,29 | 8.100 | 9,19% | 72.971 | 82,77% |

### Interpretação dos resultados

Os resultados demonstram uma diferença expressiva na satisfação dos clientes conforme a pontualidade das entregas.

Os pedidos entregues no prazo apresentaram nota média de **4,29**, enquanto os pedidos atrasados registraram média de **2,57**.

A diferença de **1,72 ponto** evidencia uma associação relevante entre atrasos e avaliações menos favoráveis.

Outro resultado importante é a proporção de avaliações negativas:

* Pedidos atrasados: **53,99%**.
* Pedidos entregues no prazo: **9,19%**.

Em contrapartida, as avaliações positivas representaram 82,77% dos pedidos entregues no prazo, contra 34,56% dos pedidos atrasados.

Esses resultados indicam que a pontualidade das entregas está fortemente associada à experiência e à percepção dos consumidores.

## 5. Exercício 02 — Distribuição das avaliações

### Objetivo

Analisar como as avaliações dos clientes estão distribuídas entre as categorias positiva, intermediária e negativa, comparando pedidos entregues no prazo e pedidos atrasados.

### Resultados

| Situação da entrega | Classificação | Pedidos | Percentual |
| --- | --- | ---: | ---: |
| Atrasado | Intermediária | 877 | 11,45% |
| Atrasado | Negativa | 4.136 | 53,99% |
| Atrasado | Positiva | 2.648 | 34,56% |
| No prazo | Intermediária | 7.092 | 8,04% |
| No prazo | Negativa | 8.100 | 9,19% |
| No prazo | Positiva | 72.971 | 82,77% |

### Interpretação dos resultados

A distribuição das avaliações reforça a diferença de satisfação entre os dois grupos.

Nos pedidos atrasados, mais da metade das avaliações foi classificada como negativa, representando 53,99% do total.

Já entre os pedidos entregues no prazo, as avaliações positivas predominaram, correspondendo a 82,77%.

A diferença entre os percentuais de avaliações positivas dos dois grupos foi de **48,21 pontos percentuais**.

Esse resultado demonstra que os pedidos entregues dentro do prazo apresentam uma proporção significativamente maior de avaliações positivas.

## 6. Exercício 03 — Duração do atraso e satisfação dos clientes

### Objetivo

Investigar se a duração do atraso apresenta relação com a satisfação dos clientes, identificando possíveis diferenças nas avaliações conforme o tempo excedente ao prazo estimado.

### Critérios de classificação

Os pedidos atrasados foram agrupados nas seguintes faixas:

* Até 3 dias.
* De 4 a 7 dias.
* De 8 a 15 dias.
* Mais de 15 dias.

A duração do atraso foi calculada considerando a diferença entre a data efetiva e a data estimada de entrega, em dias, incluindo frações de dia.

### Resultados

| Faixa de atraso | Pedidos | Nota média | Avaliações negativas | % negativas |
| --- | ---: | ---: | ---: | ---: |
| Até 3 dias | 2.636 | 3,77 | 503 | 19,08% |
| De 4 a 7 dias | 1.773 | 2,32 | 1.086 | 61,25% |
| De 8 a 15 dias | 1.917 | 1,73 | 1.503 | 78,40% |
| Mais de 15 dias | 1.335 | 1,73 | 1.044 | 78,20% |

### Interpretação dos resultados

Os resultados indicam que a duração do atraso está associada a diferenças relevantes na satisfação dos consumidores.

Pedidos com atrasos de até 3 dias apresentaram nota média de 3,77 e percentual de avaliações negativas de 19,08%.

Quando o atraso passou para a faixa de 4 a 7 dias, a nota média caiu para 2,32, enquanto as avaliações negativas aumentaram para 61,25%.

Nas faixas superiores a 7 dias, o percentual de avaliações negativas ficou próximo de 78%.

Esse comportamento sugere que atrasos mais prolongados estão associados a uma maior insatisfação dos clientes.

Embora os resultados indiquem uma tendência de piora na satisfação conforme aumenta o atraso, não há uma relação perfeitamente linear entre todas as faixas. As duas últimas categorias, por exemplo, apresentaram a mesma nota média, de 1,73.

## 7. Conclusão geral

A análise demonstra uma associação expressiva entre o desempenho das entregas e a satisfação dos clientes.

Os principais resultados identificados foram:

* Pedidos entregues no prazo apresentaram nota média de 4,29, contra 2,57 dos pedidos atrasados.
* O percentual de avaliações negativas foi de 53,99% nos pedidos atrasados, enquanto nos pedidos entregues no prazo foi de 9,19%.
* A diferença entre os percentuais de avaliações positivas dos dois grupos foi de 48,21 pontos percentuais.
* Atrasos de até 3 dias apresentaram um percentual de avaliações negativas de 19,08%.
* Para atrasos superiores a 7 dias, as avaliações negativas representaram aproximadamente 78% dos pedidos avaliados.

Os resultados reforçam a importância do acompanhamento dos prazos de entrega como indicador de desempenho logístico e como elemento relevante para a experiência do consumidor.

Do ponto de vista gerencial, o monitoramento dos atrasos pode contribuir para identificar oportunidades de melhoria no processo de distribuição, priorizar pedidos com maior risco de insatisfação e apoiar decisões relacionadas ao nível de serviço logístico.

É importante destacar que os resultados demonstram associação entre atraso e avaliação, mas não comprovam causalidade. Outros fatores relacionados à experiência de compra também podem influenciar a satisfação dos clientes.

## 8. Considerações metodológicas e limitações

Para interpretar corretamente os resultados, devem ser consideradas algumas limitações:

* A análise considera apenas pedidos com status `delivered` e datas válidas para classificação da pontualidade.
* As avaliações foram consolidadas por pedido, utilizando a média das notas disponíveis. Portanto, a unidade de análise é o pedido, e não cada avaliação individual.
* Quando um pedido possui mais de uma avaliação, a nota média pode apresentar valores decimais.
* A classificação das avaliações foi realizada com base na nota média consolidada por pedido.
* A análise identifica associações entre atrasos e satisfação, mas não permite afirmar que o atraso seja o único fator responsável por avaliações negativas.

Os resultados devem ser interpretados considerando esses critérios.

## 9. Arquivo SQL

As consultas utilizadas para desenvolver esta análise estão disponíveis no seguinte arquivo:

[`analise_04_atrasos_satisfacao.sql`](../sql/analise_04_atrasos_satisfacao.sql)

## 10. Fonte dos dados

Brazilian E-Commerce Public Dataset by Olist.

Base de dados disponibilizada publicamente para estudos e análises sobre operações de comércio eletrônico no Brasil.

Fonte: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Licença informada na distribuição original: CC BY-NC-SA 4.0.