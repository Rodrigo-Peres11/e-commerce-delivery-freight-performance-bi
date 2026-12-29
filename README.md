# E-commerce Delivery & Freight Performance BI

## Sobre o projeto

Projeto de análise de dados desenvolvido a partir do **Brazilian E-Commerce Public Dataset by Olist**, com o objetivo de avaliar o desempenho logístico do comércio eletrônico brasileiro.

A iniciativa busca transformar dados operacionais em informações relevantes para a tomada de decisão, explorando indicadores de entregas, custos de frete, distribuição geográfica e satisfação dos clientes.

O projeto utiliza SQL, Excel e Power BI para desenvolver um fluxo analítico que envolve extração, tratamento, análise e visualização de dados.

## Objetivos

- Avaliar a pontualidade das entregas.
- Analisar o tempo médio entre a compra e a entrega.
- Investigar os custos de frete e sua representatividade em relação ao valor dos produtos.
- Identificar diferenças de desempenho entre regiões.
- Analisar a relação entre atrasos e satisfação dos clientes.
- Desenvolver indicadores e dashboards para apoiar a tomada de decisão.

## Fonte de dados

**Brazilian E-Commerce Public Dataset by Olist**

A base contém informações reais de pedidos, clientes, vendedores, produtos, pagamentos, avaliações e dados geográficos.

O conjunto de dados contempla operações realizadas entre 2016 e 2018.

Fonte original: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Ferramentas e tecnologias

- **MySQL:** consultas, extração, tratamento e análise de dados.
- **Excel 365:** tratamento complementar, exploração de dados e análises.
- **Power BI:** modelagem de dados, indicadores e dashboards.
- **GitHub:** versionamento e documentação do projeto.

## Estrutura do projeto

```text
e-commerce-delivery-freight-performance-bi/
│
├── README.md
│
├── sql/
│   └── analise_01_desempenho_entregas.sql
│
├── docs/
│   └── analise_01_desempenho_entregas.md
│
├── excel/
│
└── power-bi/
```

## Análises desenvolvidas

### 01. Desempenho das entregas

- Indicadores gerais de pontualidade.
- Percentual de entregas no prazo e atrasadas.
- Tempo médio entre compra e entrega.
- Evolução mensal do desempenho logístico.

**Principais resultados iniciais:**

- Pontualidade geral: 91,89%.
- Entregas analisadas com datas válidas: 96.470.
- Entregas atrasadas: 7.826.
- Tempo médio de entrega: 12,54 dias.

### 02. Análise de custos de frete

*Em desenvolvimento.*

- Frete total e médio por pedido.
- Representatividade do frete em relação ao valor dos produtos.
- Comparação dos custos por região.

### 03. Análise geográfica

*Planejada.*

- Distribuição dos pedidos por estado e região.
- Desempenho das entregas por localização.
- Identificação de regiões com maiores tempos de entrega.

### 04. Satisfação dos clientes

*Planejada.*

- Distribuição das avaliações dos pedidos.
- Relação entre atrasos e avaliações.
- Identificação de possíveis impactos na experiência do cliente.

### 05. Dashboard e análise integrada

*Planejada.*

Consolidação dos indicadores em painéis interativos no Power BI, permitindo acompanhar o desempenho logístico e apoiar a tomada de decisão.

## Observações sobre os dados

As análises respeitam a estrutura e as limitações da base original.

A base não disponibiliza uma identificação confiável da transportadora responsável por cada pedido. Portanto, o projeto não realiza comparações de desempenho entre transportadoras.

Os dados originais são mantidos como referência, com conversões e tratamentos realizados durante as consultas ou em estruturas analíticas separadas.

## Resultados esperados

Ao final do projeto, espera-se apresentar uma solução analítica que demonstre a aplicação integrada de SQL, Excel e Power BI na investigação de problemas operacionais e na geração de indicadores relevantes para a gestão logística.

## Licença e atribuição

Os dados utilizados são provenientes do Brazilian E-Commerce Public Dataset by Olist, disponibilizado sob licença **CC BY-NC-SA 4.0**.

A utilização dos dados deve respeitar os termos da licença original e os devidos créditos aos responsáveis pela publicação da base.
