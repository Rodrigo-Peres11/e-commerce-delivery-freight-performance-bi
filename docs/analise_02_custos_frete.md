# Análise 02 — Custos de Frete

## 1. Objetivo

Analisar os custos de frete associados aos pedidos do e-commerce brasileiro da Olist, identificando o valor total movimentado, o frete médio por pedido e a representatividade do frete em relação ao valor dos produtos.

A análise também compara os custos entre os estados e as macrorregiões brasileiras, buscando identificar diferenças geográficas relevantes para a gestão logística.

## 2. Fonte de dados e tabelas utilizadas

**Base de dados:** Brazilian E-Commerce Public Dataset by Olist.

**Banco de dados:** MySQL — `olist_ecommerce_bi`

**Tabelas utilizadas:**
- `order_items`: valores dos produtos e do frete por item.
- `orders`: identificação dos pedidos e relacionamento com os clientes.
- `customer`: identificação do estado de destino dos pedidos.

**Campos utilizados:**
- `order_items.order_id`
- `order_items.price`
- `order_items.freight_value`
- `orders.order_id`
- `orders.customer_id`
- `customer.customer_id`
- `customer.customer_state`

Os campos `price` e `freight_value` foram importados como `TEXT`. Por isso, as consultas utilizam `TRIM()`, `NULLIF()` e `CAST()` para converter os valores em números decimais durante a análise, sem modificar as tabelas originais.

## 3. Metodologia e regras de cálculo

A tabela `order_items` possui uma linha para cada item comprado. Como um pedido pode conter vários itens, os valores de produtos e frete foram inicialmente agregados por `order_id`.

Essa consolidação evita multiplicar os valores financeiros quando os dados são relacionados à tabela de pedidos e à localização dos clientes.

Os indicadores foram definidos da seguinte maneira:

- **Valor total dos produtos:** soma dos valores `price` dos itens de cada pedido.
- **Valor total do frete:** soma dos valores `freight_value` dos itens de cada pedido.
- **Frete médio por pedido:** média do frete total consolidado por pedido.
- **Frete sobre produtos (%):** soma do frete dividida pela soma do valor dos produtos, multiplicada por 100.
- **Custo total por estado ou região:** soma dos valores de frete dos pedidos associados à respectiva localização.

Para a análise geográfica, os pedidos foram associados ao estado do cliente por meio do campo `customer_state`. As macrorregiões foram definidas conforme a divisão geográfica oficial do Brasil.

## 4. Indicadores gerais de custos de frete

| Indicador | Resultado |
|---|---:|
| Pedidos com itens | 98.666 |
| Total de itens | 112.650 |
| Valor total dos produtos | R$ 13.591.643,70 |
| Custo total de frete | R$ 2.251.909,54 |
| Frete médio por pedido | R$ 22,82 |
| Frete sobre o valor dos produtos | 16,57% |

### Interpretação dos resultados

O custo total de frete foi de **R$ 2.251.909,54**, considerando 98.666 pedidos com itens.

O frete médio foi de **R$ 22,82 por pedido**. Já a representatividade do frete sobre o valor dos produtos foi de **16,57%**. Em termos práticos, para cada R$ 100,00 em produtos, aproximadamente R$ 16,57 correspondem ao frete.

O percentual foi calculado pela razão entre os valores totais agregados, e não pela média dos percentuais individuais dos pedidos.

## 5. Análise dos custos por estado

A análise estadual permite identificar diferenças no custo médio de entrega e na representatividade do frete em relação ao valor dos produtos.

| Estado | Pedidos | Valor dos produtos | Custo total de frete | Frete médio | Frete sobre produtos |
|---|---:|---:|---:|---:|---:|
| RR | 46 | R$ 7.829,43 | R$ 2.235,19 | R$ 48,59 | 28,55% |
| PB | 532 | R$ 115.268,08 | R$ 25.719,73 | R$ 48,35 | 22,31% |
| RO | 247 | R$ 46.140,64 | R$ 11.417,38 | R$ 46,22 | 24,74% |
| AC | 81 | R$ 15.982,95 | R$ 3.686,75 | R$ 45,52 | 23,07% |
| PI | 493 | R$ 86.914,08 | R$ 21.218,20 | R$ 43,04 | 24,41% |
| MA | 740 | R$ 119.648,22 | R$ 31.523,77 | R$ 42,60 | 26,35% |
| TO | 279 | R$ 49.621,74 | R$ 11.732,68 | R$ 42,05 | 23,64% |
| AP | 68 | R$ 13.474,30 | R$ 2.788,50 | R$ 41,01 | 20,69% |
| SE | 345 | R$ 58.920,85 | R$ 14.111,47 | R$ 40,90 | 23,95% |
| PA | 970 | R$ 178.947,81 | R$ 38.699,30 | R$ 39,90 | 21,63% |
| RN | 482 | R$ 83.034,98 | R$ 18.860,10 | R$ 39,13 | 22,71% |
| AL | 411 | R$ 80.314,81 | R$ 15.914,59 | R$ 38,72 | 19,82% |
| AM | 147 | R$ 22.356,84 | R$ 5.478,89 | R$ 37,27 | 24,51% |
| CE | 1.327 | R$ 227.254,71 | R$ 48.351,59 | R$ 36,44 | 21,28% |
| PE | 1.648 | R$ 262.788,03 | R$ 59.449,66 | R$ 36,07 | 22,62% |
| MT | 903 | R$ 156.453,53 | R$ 29.715,43 | R$ 32,91 | 18,99% |
| BA | 3.358 | R$ 511.349,99 | R$ 100.156,68 | R$ 29,83 | 19,59% |
| MS | 709 | R$ 116.812,64 | R$ 19.144,03 | R$ 27,00 | 16,39% |
| GO | 2.007 | R$ 294.591,95 | R$ 53.114,98 | R$ 26,46 | 18,03% |
| RS | 5.432 | R$ 750.304,02 | R$ 135.522,74 | R$ 24,95 | 18,06% |
| SC | 3.612 | R$ 520.553,34 | R$ 89.660,26 | R$ 24,82 | 17,22% |
| ES | 2.025 | R$ 275.037,31 | R$ 49.764,60 | R$ 24,58 | 18,09% |
| RJ | 12.762 | R$ 1.824.092,67 | R$ 305.589,31 | R$ 23,95 | 16,75% |
| DF | 2.125 | R$ 302.603,94 | R$ 50.625,50 | R$ 23,82 | 16,73% |
| PR | 4.998 | R$ 683.083,76 | R$ 117.851,68 | R$ 23,58 | 17,25% |
| MG | 11.544 | R$ 1.585.308,03 | R$ 270.853,46 | R$ 23,46 | 17,09% |
| SP | 41.375 | R$ 5.202.955,05 | R$ 718.723,07 | R$ 17,37 | 13,81% |

### Principais observações

**Estados com maior frete médio**

- RR: R$ 48,59 por pedido.
- PB: R$ 48,35 por pedido.
- RO: R$ 46,22 por pedido.
- AC: R$ 45,52 por pedido.
- PI: R$ 43,04 por pedido.

Roraima apresentou o maior frete médio, mas possui apenas 46 pedidos na amostra. A Paraíba apresentou média semelhante, com 532 pedidos. Portanto, os resultados de estados com volumes menores devem ser interpretados com cautela.

**Estados com maior custo total de frete**

- SP: R$ 718.723,07.
- RJ: R$ 305.589,31.
- MG: R$ 270.853,46.
- RS: R$ 135.522,74.
- PR: R$ 117.851,68.

São Paulo concentra o maior custo total, acompanhado de um volume expressivo de pedidos. Isso demonstra a importância de diferenciar custo total de custo médio: um estado pode concentrar grande parte do gasto devido ao volume, mesmo apresentando frete médio relativamente baixo.

**Estados com maior representatividade do frete**

- RR: 28,55%.
- MA: 26,35%.
- RO: 24,74%.
- PI: 24,41%.
- SE: 23,95%.

São Paulo apresentou a menor representatividade entre os estados analisados, com 13,81%.

Esses resultados indicam que o frete possui peso proporcionalmente maior sobre o valor dos produtos em alguns estados, especialmente nas regiões Norte e Nordeste.

## 6. Análise dos custos por macrorregião

Para ampliar a visão gerencial, os estados foram agrupados nas cinco macrorregiões brasileiras.

| Região | Pedidos | Valor dos produtos | Custo total de frete | Frete médio | Frete sobre produtos |
|---|---:|---:|---:|---:|---:|
| Norte | 1.838 | R$ 334.353,71 | R$ 76.038,69 | R$ 41,37 | 22,74% |
| Nordeste | 9.336 | R$ 1.545.493,75 | R$ 335.305,79 | R$ 35,92 | 21,70% |
| Centro-Oeste | 5.744 | R$ 870.462,06 | R$ 152.599,94 | R$ 26,57 | 17,53% |
| Sul | 14.042 | R$ 1.953.941,12 | R$ 343.034,68 | R$ 24,43 | 17,56% |
| Sudeste | 67.706 | R$ 8.887.393,06 | R$ 1.344.930,44 | R$ 19,86 | 15,13% |

### Principais observações

**Região Norte**

Apresentou o maior frete médio, de R$ 41,37 por pedido, e representatividade de 22,74% sobre o valor dos produtos.

**Região Nordeste**

Registrou o segundo maior frete médio, de R$ 35,92, e representatividade de 21,70%.

**Região Sudeste**

Concentrou 67.706 pedidos e R$ 1.344.930,44 em custos de frete, o maior valor absoluto entre as regiões. Apesar disso, apresentou o menor frete médio, de R$ 19,86, e a menor representatividade, de 15,13%.

**Regiões Sul e Centro-Oeste**

Apresentaram indicadores intermediários. O Sul registrou frete médio de R$ 24,43 e o Centro-Oeste, R$ 26,57. A representatividade do frete foi próxima: 17,56% e 17,53%, respectivamente.

## 7. Interpretação para o negócio

A análise evidencia três aspectos relevantes:

1. **Diferenças geográficas:** o frete médio varia de R$ 19,86 no Sudeste a R$ 41,37 no Norte, considerando as macrorregiões.
2. **Concentração financeira:** o Sudeste concentra o maior custo total de frete, principalmente pelo volume de pedidos.
3. **Peso do frete:** nas regiões Norte e Nordeste, o frete representa mais de 21% do valor dos produtos, enquanto no Sudeste representa 15,13%.

Os resultados sugerem diferenças relevantes na estrutura de custos conforme a localização do cliente. Entretanto, não é possível atribuir essas diferenças exclusivamente à eficiência logística. Distância, características dos pedidos, composição dos produtos e outros fatores podem influenciar os valores observados.

## 8. Cuidados e limitações da análise

1. Os valores de produtos e frete foram consolidados por pedido antes dos relacionamentos geográficos, evitando duplicidade de valores em pedidos com vários itens.
2. A análise considera pedidos que possuem registros em `order_items` e correspondência com clientes na tabela `customer`.
3. O frete médio por estado ou região representa a média dos valores totais de frete por pedido, não a média por item.
4. O percentual de frete sobre produtos é calculado pela razão entre as somas agregadas de frete e de produtos.
5. Estados com baixo volume de pedidos podem apresentar médias mais sensíveis a poucos registros.
6. A base não disponibiliza uma identificação confiável da transportadora responsável por cada pedido. Portanto, não são realizadas comparações entre transportadoras.
7. Os resultados são descritivos e não demonstram, isoladamente, as causas das diferenças de custos entre as localidades.

## 9. Conclusão

A operação analisada apresentou custo total de frete de **R$ 2.251.909,54**, com frete médio de **R$ 22,82 por pedido** e representatividade de **16,57%** sobre o valor dos produtos.

A análise geográfica identificou custos médios mais elevados nas regiões Norte e Nordeste. O Sudeste, por sua vez, concentrou o maior custo total, mas apresentou o menor frete médio entre as macrorregiões.

Essas diferenças mostram a importância de acompanhar os custos logísticos tanto pela perspectiva do valor total quanto pelo custo médio e sua representatividade sobre os produtos.

Os resultados estabelecem uma base para as próximas análises, que investigarão o desempenho das entregas por localização, permitindo relacionar os custos de frete aos prazos e à experiência dos clientes.

## 10. Tecnologias e conceitos utilizados

- MySQL
- MySQL Workbench
- SQL
- Common Table Expressions (CTEs)
- CAST(), TRIM() e NULLIF()
- SUM(), COUNT() e AVG()
- ROUND()
- INNER JOIN
- GROUP BY e ORDER BY
- CASE WHEN
- Agregação de dados por pedido
- Indicadores de custos logísticos (KPIs)

## 11. Arquivo SQL relacionado

As consultas utilizadas para gerar os indicadores gerais, a análise por estado e a análise por macrorregião estão disponíveis em:

[`sql/analise_02_custos_frete.sql`](../sql/analise_02_custos_frete.sql)

## 12. Fonte dos dados

Brazilian E-Commerce Public Dataset by Olist.

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Dados disponibilizados sob licença CC BY-NC-SA 4.0. A utilização deve respeitar os termos da licença original e os devidos créditos aos responsáveis pela publicação.
