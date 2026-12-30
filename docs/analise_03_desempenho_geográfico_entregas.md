# Análise 03 — Desempenho Geográfico das Entregas

## 1. Objetivo da análise

Esta análise tem como objetivo avaliar o desempenho das entregas do e-commerce Olist sob uma perspectiva geográfica, identificando diferenças entre os estados e as macrorregiões brasileiras.

O estudo considera indicadores de pontualidade, volume de pedidos, tempo médio de entrega e atraso médio, buscando identificar regiões com maior concentração de atrasos e diferenças relevantes no desempenho logístico.

Também são realizadas comparações com os resultados da **Análise 02 — Custos de Frete**, permitindo observar possíveis associações entre os custos de transporte e o desempenho das entregas.

## 2. Fonte de dados e tabelas utilizadas

Foram utilizadas as seguintes tabelas:

* `orders`: informações dos pedidos, datas de compra, entrega e previsão de entrega.
* `customer`: informações geográficas dos clientes, incluindo estado de destino.

O relacionamento entre as tabelas foi realizado por meio do campo `customer_id`.

A localização considerada corresponde ao estado do cliente, representando o destino do pedido.

## 3. Metodologia

Foram considerados somente os pedidos com status `delivered`.

As datas, originalmente armazenadas como texto, foram convertidas utilizando a função `STR_TO_DATE`.

Os indicadores foram calculados conforme os seguintes critérios:

| Indicador | Metodologia |
| --- | --- |
| **Total de pedidos** | Quantidade de pedidos entregues por estado ou região |
| **Pedidos com datas válidas** | Pedidos com data de entrega e data prevista disponíveis |
| **Entregas no prazo** | Data de entrega menor ou igual à data prevista |
| **Entregas atrasadas** | Data de entrega posterior à data prevista |
| **Pontualidade (%)** | Entregas no prazo / pedidos com datas válidas |
| **Percentual de atrasos (%)** | Entregas atrasadas / pedidos com datas válidas |
| **Tempo médio de entrega** | Média de dias entre a compra e a entrega |
| **Atraso médio** | Média de dias entre a data prevista e a entrega, considerando somente pedidos atrasados |

Os resultados foram organizados em duas perspectivas: estadual e regional.

## 4. Resultados — Desempenho por estado

A análise estadual identificou diferenças relevantes na pontualidade e no tempo médio de entrega entre os destinos.

### 4.1 Indicadores por estado

| Estado | Pedidos | Datas válidas | No prazo | Atrasados | Pontualidade (%) | Atrasos (%) | Tempo médio (dias) | Atraso médio (dias) |
| :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| AL | 397 | 397 | 302 | 95 | 76,07 | 23,93 | 24,52 | 9,23 |
| MA | 717 | 717 | 576 | 141 | 80,33 | 19,67 | 21,55 | 9,95 |
| PI | 476 | 476 | 400 | 76 | 84,03 | 15,97 | 19,44 | 12,28 |
| CE | 1.279 | 1.279 | 1.083 | 196 | 84,68 | 15,32 | 21,25 | 14,30 |
| SE | 335 | 335 | 284 | 51 | 84,78 | 15,22 | 21,50 | 16,87 |
| BA | 3.256 | 3.256 | 2.799 | 457 | 85,96 | 14,04 | 19,31 | 11,08 |
| RJ | 12.350 | 12.350 | 10.686 | 1.664 | 86,53 | 13,47 | 15,29 | 12,83 |
| TO | 274 | 274 | 239 | 35 | 87,23 | 12,77 | 17,64 | 5,63 |
| PA | 946 | 946 | 829 | 117 | 87,63 | 12,37 | 23,75 | 12,28 |
| ES | 1.995 | 1.995 | 1.751 | 244 | 87,77 | 12,23 | 15,77 | 10,57 |
| RR | 41 | 41 | 36 | 5 | 87,80 | 12,20 | 29,36 | 37,07 |
| MS | 701 | 701 | 620 | 81 | 88,45 | 11,55 | 15,60 | 7,65 |
| PB | 517 | 517 | 460 | 57 | 88,97 | 11,03 | 20,41 | 10,44 |
| PE | 1.593 | 1.593 | 1.421 | 172 | 89,20 | 10,80 | 18,43 | 11,32 |
| RN | 474 | 474 | 423 | 51 | 89,24 | 10,76 | 19,26 | 13,12 |
| SC | 3.546 | 3.546 | 3.200 | 346 | 90,24 | 9,76 | 14,93 | 7,68 |
| GO | 1.957 | 1.957 | 1.797 | 160 | 91,82 | 8,18 | 15,59 | 9,77 |
| RS | 5.345 | 5.344 | 4.962 | 382 | 92,85 | 7,15 | 15,28 | 9,39 |
| DF | 2.080 | 2.080 | 1.933 | 147 | 92,93 | 7,07 | 12,95 | 6,62 |
| MT | 886 | 886 | 826 | 60 | 93,23 | 6,77 | 18,03 | 9,99 |
| SP | 40.501 | 40.494 | 38.107 | 2.387 | 94,11 | 5,89 | 8,74 | 7,01 |
| MG | 11.354 | 11.354 | 10.717 | 637 | 94,39 | 5,61 | 11,99 | 7,51 |
| PR | 4.923 | 4.923 | 4.677 | 246 | 95,00 | 5,00 | 11,97 | 7,38 |
| AP | 67 | 67 | 64 | 3 | 95,52 | 4,48 | 27,17 | 48,83 |
| AM | 145 | 145 | 139 | 6 | 95,86 | 4,14 | 26,40 | 20,88 |
| AC | 80 | 80 | 77 | 3 | 96,25 | 3,75 | 21,02 | 19,01 |
| RO | 243 | 243 | 236 | 7 | 97,12 | 2,88 | 19,35 | 6,15 |

### 4.2 Principais resultados estaduais

#### Estados com menor pontualidade

| Estado | Pontualidade |
| :---: | ---: |
| AL | 76,07% |
| MA | 80,33% |
| PI | 84,03% |
| CE | 84,68% |
| SE | 84,78% |

Alagoas apresenta o resultado mais crítico, com **76,07% de entregas realizadas no prazo**. Isso significa que 23,93% dos pedidos analisados nesse estado foram entregues após a data prevista.

Maranhão também merece atenção, com 19,67% de atrasos.

Observa-se concentração de estados do Nordeste entre os menores percentuais de pontualidade.

#### Estados com maior pontualidade

| Estado | Pontualidade |
| :---: | ---: |
| RO | 97,12% |
| AC | 96,25% |
| AM | 95,86% |
| AP | 95,52% |
| PR | 95,00% |

Rondônia apresenta o maior percentual de pontualidade, com **97,12%**.

Entretanto, os volumes de pedidos variam significativamente entre os estados. Rondônia possui 243 pedidos, enquanto São Paulo apresenta 40.501. Por esse motivo, os resultados de estados com menor volume devem ser interpretados com cautela.

#### Tempo médio de entrega

Roraima apresenta o maior tempo médio de entrega entre os estados, com **29,36 dias**, seguido por Amapá, com 27,17 dias, e Amazonas, com 26,40 dias.

São Paulo apresenta tempo médio de **8,74 dias**, o menor entre os estados com maior volume de pedidos.

Um ponto importante é que pontualidade e velocidade de entrega são indicadores diferentes. Uma entrega pode demorar mais dias e ainda cumprir o prazo prometido ao cliente.

Por exemplo, Amapá apresenta 95,52% de pontualidade, mesmo com tempo médio de entrega de 27,17 dias.

## 5. Resultados — Desempenho por macrorregião

Para ampliar a análise estadual, os resultados foram consolidados nas cinco macrorregiões brasileiras.

A classificação geográfica foi realizada por meio do agrupamento dos estados nas seguintes regiões:

* Norte
* Nordeste
* Centro-Oeste
* Sudeste
* Sul

### 5.1 Indicadores por região

| Região | Pedidos | Datas válidas | No prazo | Atrasados | Pontualidade (%) | Atrasos (%) | Tempo médio (dias) | Atraso médio (dias) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Nordeste | 9.044 | 9.044 | 7.748 | 1.296 | 85,67 | 14,33 | 19,98 | 11,69 |
| Norte | 1.796 | 1.796 | 1.620 | 176 | 90,20 | 9,80 | 22,57 | 12,45 |
| Centro-Oeste | 5.624 | 5.624 | 5.176 | 448 | 92,03 | 7,97 | 15,00 | 8,38 |
| Sudeste | 66.200 | 66.193 | 61.261 | 4.932 | 92,55 | 7,45 | 10,73 | 9,21 |
| Sul | 13.814 | 13.813 | 12.839 | 974 | 92,95 | 7,05 | 14,01 | 8,27 |

### 5.2 Principais resultados regionais

#### Nordeste — menor pontualidade

A região apresenta o menor percentual de entregas no prazo, com **85,67%**, e a maior proporção de atrasos, de 14,33%.

O atraso médio é de 11,69 dias, enquanto o tempo médio de entrega alcança 19,98 dias.

Esse resultado está alinhado aos indicadores estaduais, especialmente aos desempenhos de Alagoas e Maranhão.

#### Norte — maior tempo médio de entrega

O Norte apresenta o maior tempo médio de entrega entre as regiões, com **22,57 dias**.

Sua pontualidade é de 90,20%, superior à do Nordeste, mas inferior à das demais regiões.

O atraso médio é de 12,45 dias.

#### Sul — maior pontualidade

O Sul apresenta o melhor percentual de entregas no prazo, com **92,95%**.

A região também possui o menor atraso médio, de 8,27 dias.

#### Sudeste — maior volume de pedidos e menor tempo médio

O Sudeste concentra **66.200 pedidos**, aproximadamente 68,6% dos pedidos analisados nesta etapa.

Apresenta o menor tempo médio de entrega, com 10,73 dias, e pontualidade de 92,55%.

#### Centro-Oeste — desempenho intermediário

A região apresenta pontualidade de 92,03%, tempo médio de entrega de 15 dias e atraso médio de 8,38 dias.

## 6. Comparação com a Análise 02 — Custos de Frete

A comparação dos indicadores geográficos de entrega com os resultados de custos de frete permite identificar associações relevantes entre as regiões.

| Região | Frete médio por pedido (R\$) | Pontualidade (%) | Tempo médio de entrega (dias) |
| --- | ---: | ---: | ---: |
| Norte | 41,37 | 90,20 | 22,57 |
| Nordeste | 35,92 | 85,67 | 19,98 |
| Centro-Oeste | 26,57 | 92,03 | 15,00 |
| Sul | 24,43 | 92,95 | 14,01 |
| Sudeste | 19,86 | 92,55 | 10,73 |

Os resultados mostram que Norte e Nordeste apresentam os maiores valores médios de frete e os maiores tempos médios de entrega.

O Sudeste apresenta o menor frete médio e o menor tempo médio de entrega.

Essa relação representa uma **associação descritiva entre os indicadores**, não sendo suficiente para afirmar que o custo de frete causa maior tempo de entrega ou atrasos.

Distância, características dos pedidos, localização dos clientes, prazos prometidos e outros fatores podem influenciar os resultados.

## 7. Limitações e cuidados metodológicos

Durante a análise, foram considerados os seguintes pontos:

* Foram utilizados somente pedidos com status `delivered`.
* A avaliação de pontualidade considera apenas pedidos com data de entrega e data prevista válidas.
* O tempo médio de entrega considera pedidos com datas válidas de compra e entrega.
* O atraso médio considera exclusivamente pedidos entregues após a data prevista.
* O estado utilizado representa o destino do pedido, conforme o cadastro do cliente.
* Estados com baixo volume de pedidos podem apresentar indicadores mais sensíveis a casos individuais.
* A base não possui identificação de transportadoras responsáveis por cada pedido, impossibilitando comparações diretas entre transportadoras.
* Os dados representam a operação observada na base pública da Olist, não todo o comércio eletrônico brasileiro.

### 7.1 Consistência dos resultados

Os indicadores gerais da análise foram conciliados com a Análise 01:

| Indicador | Resultado |
| --- | ---: |
| Total de pedidos entregues | 96.478 |
| Pedidos com datas válidas para pontualidade | 96.470 |
| Entregas no prazo | 88.644 |
| Entregas atrasadas | 7.826 |
| Pedidos sem datas válidas para pontualidade | 8 |

A soma dos pedidos por macrorregião também corresponde aos **96.478 pedidos entregues** considerados na análise.

## 8. Conclusão

A análise geográfica identificou diferenças relevantes no desempenho das entregas entre os estados e as macrorregiões brasileiras.

Os principais pontos identificados foram:

1. **Nordeste:** apresenta a menor pontualidade, com 85,67% das entregas realizadas no prazo.
2. **Norte:** possui o maior tempo médio de entrega, com 22,57 dias.
3. **Sul:** apresenta a maior pontualidade, com 92,95%, e o menor atraso médio, de 8,27 dias.
4. **Sudeste:** concentra aproximadamente 68,6% dos pedidos analisados e apresenta o menor tempo médio de entrega, de 10,73 dias.
5. **Custos de frete:** a comparação identificou associação entre regiões com maiores valores médios de frete e maiores tempos médios de entrega.

Os resultados demonstram a importância de analisar o desempenho logístico considerando não apenas o volume de pedidos, mas também a localização dos clientes, os prazos prometidos e os custos envolvidos.

Esta análise fornece subsídios para a identificação de regiões que merecem maior atenção em futuras avaliações de desempenho operacional.

## 9. Arquivo SQL relacionado

As consultas utilizadas nesta análise estão disponíveis em:

[`sql/analise_03_desempenho_geografico.sql`](../sql/analise_03_desempenho_geografico.sql)

---

**Projeto:** E-commerce Delivery & Freight Performance BI\
**Ferramenta:** MySQL Workbench\
**Fonte de dados:** Brazilian E-Commerce Public Dataset by Olist\
**Análise:** 03 — Desempenho Geográfico das Entregas