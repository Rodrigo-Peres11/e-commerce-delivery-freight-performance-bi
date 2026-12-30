# Análise 01 — Desempenho das Entregas

## 1. Objetivo

Avaliar o desempenho das entregas do e-commerce brasileiro da Olist, utilizando os dados de pedidos para medir a pontualidade e o tempo médio entre a compra e a entrega ao cliente.

Esta análise estabelece uma visão inicial da operação logística e prepara a base para investigações posteriores sobre frete, distribuição geográfica e satisfação dos clientes.

## 2. Fonte de dados e tabelas utilizadas

- **Base:** Brazilian E-Commerce Public Dataset by Olist.
- **Tabela principal:** `orders`.
- **Campos utilizados:**
  - `order_id`
  - `order_status`
  - `order_purchase_timestamp`
  - `order_delivered_customer_date`
  - `order_estimated_delivery_date`

As colunas foram importadas inicialmente como `TEXT`. Por isso, as consultas convertem os campos de data com `STR_TO_DATE()` durante a análise, sem modificar a tabela bruta.

## 3. Metodologia e regras de cálculo

- Foram considerados pedidos com status `delivered`.
- **Entrega no prazo:** data efetiva de entrega menor ou igual à data estimada.
- **Entrega atrasada:** data efetiva de entrega posterior à data estimada.
- **Percentual de pontualidade:** entregas no prazo divididas pelo total de entregas com datas efetiva e estimada válidas.
- **Tempo médio de entrega:** diferença, em dias, entre a data da compra e a data efetiva de entrega.

Registros sem datas necessárias para determinado indicador não entram no respectivo cálculo. Na análise mensal, foram considerados apenas registros com data de compra, data efetiva e data estimada válidas.

## 4. Análise geral

| Indicador | Resultado |
|---|---:|
| Pedidos com status entregue | 96.478 |
| Entregas com datas válidas para pontualidade | 96.470 |
| Entregas no prazo | 88.644 |
| Entregas atrasadas | 7.826 |
| Pontualidade | 91,89% |
| Tempo médio entre compra e entrega | 12,56 dias |

### Interpretação

A operação apresentou pontualidade geral de **91,89%**, considerando os 96.470 pedidos com datas válidas para comparação. Isso significa que aproximadamente 8,11% dessas entregas ocorreram depois da data estimada.

O tempo médio entre a compra e a entrega foi de **12,56 dias**.

Há uma diferença de oito registros entre o total de pedidos entregues e aqueles com datas válidas para medir pontualidade. Esses registros não devem ser classificados como pontuais ou atrasados sem as datas necessárias.

## 5. Evolução mensal

A consulta mensal permite observar como o volume de entregas, a pontualidade e o tempo médio variaram ao longo do período.

| Mês | Entregas | No prazo | Atrasadas | Pontualidade | Média (dias) |
|---|---:|---:|---:|---:|---:|
| 2016-09 | 1 | 0 | 1 | 0.00% | 54.79 |
| 2016-10 | 265 | 262 | 3 | 98.87% | 19.58 |
| 2016-12 | 1 | 1 | 0 | 100.00% | 4.67 |
| 2017-01 | 750 | 727 | 23 | 96.93% | 12.63 |
| 2017-02 | 1.653 | 1.600 | 53 | 96.79% | 13.15 |
| 2017-03 | 2.546 | 2.404 | 142 | 94.42% | 12.93 |
| 2017-04 | 2.303 | 2.122 | 181 | 92.14% | 14.90 |
| 2017-05 | 3.545 | 3.417 | 128 | 96.39% | 11.30 |
| 2017-06 | 3.135 | 3.014 | 121 | 96.14% | 11.99 |
| 2017-07 | 3.872 | 3.739 | 133 | 96.57% | 11.57 |
| 2017-08 | 4.193 | 4.054 | 139 | 96.68% | 11.13 |
| 2017-09 | 4.150 | 3.934 | 216 | 94.80% | 11.83 |
| 2017-10 | 4.478 | 4.241 | 237 | 94.71% | 11.84 |
| 2017-11 | 7.288 | 6.245 | 1.043 | 85.69% | 15.14 |
| 2017-12 | 5.513 | 5.051 | 462 | 91.62% | 15.37 |
| 2018-01 | 7.069 | 6.605 | 464 | 93.44% | 14.06 |
| 2018-02 | 6.555 | 5.507 | 1.048 | 84.01% | 16.92 |
| 2018-03 | 7.003 | 5.507 | 1.496 | 78.64% | 16.28 |
| 2018-04 | 6.798 | 6.437 | 361 | 94.69% | 11.48 |
| 2018-05 | 6.749 | 6.193 | 556 | 91.76% | 11.40 |
| 2018-06 | 6.096 | 6.013 | 83 | 98.64% | 9.22 |
| 2018-07 | 6.156 | 5.880 | 276 | 95.52% | 8.94 |
| 2018-08 | 6.351 | 5.691 | 660 | 89.61% | 7.71 |

### Principais observações

- **Maior volume:** novembro de 2017, com 7.288 entregas consideradas na série mensal.
- **Menor pontualidade:** março de 2018, com 78,64% e 1.496 entregas atrasadas.
- **Outros meses de atenção:** fevereiro de 2018 (84,01% de pontualidade) e novembro de 2017 (85,69%).
- **Melhor pontualidade entre os meses com volume relevante:** junho de 2018, com 98,64%.
- **Menor tempo médio mensal:** agosto de 2018, com 7,71 dias.
- Os meses iniciais apresentam volumes muito pequenos. Por isso, percentuais e médias desses meses devem ser interpretados com cautela.

A série sugere oscilações importantes na pontualidade, especialmente entre novembro de 2017 e março de 2018. O aumento de atrasos nesses meses é um ponto relevante para aprofundamento, mas esta análise isolada não permite afirmar a causa.

## 6. Cuidados na interpretação

1. A série mensal considera apenas pedidos com as três datas necessárias válidas. Por isso, sua soma pode diferir do total geral de pedidos entregues.
2. A ausência de um mês na tabela significa que não houve registros que atendessem aos filtros da consulta naquele mês; não significa necessariamente ausência de pedidos na base.
3. A análise é descritiva: identifica variações e períodos críticos, mas não demonstra causalidade.
4. A base não disponibiliza uma identificação confiável da transportadora responsável por cada pedido. Portanto, não são feitas comparações de desempenho entre transportadoras.

## 7. Conclusão

Os resultados mostram uma pontualidade geral elevada, de 91,89%, mas a evolução mensal revela períodos de deterioração expressiva, com destaque para março de 2018. O tempo médio geral foi de 12,56 dias.

Esses indicadores formam a linha de base da análise logística. As próximas etapas devem aprofundar os custos de frete e as diferenças entre regiões, para investigar fatores que possam estar associados ao desempenho das entregas.

## 8. Consultas SQL

As consultas que reproduzem os indicadores gerais e a evolução mensal estão no arquivo [`analise_01_desempenho_entregas.sql`](analise_01_desempenho_entregas.sql).

## 9. Tecnologias

- MySQL
- MySQL Workbench
- SQL (CTEs, funções de data, agregações e expressões condicionais)
- GitHub para versionamento e documentação
