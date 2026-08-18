# SQL Analytics — E-commerce

Estudo de portfólio com um pequeno modelo relacional de e-commerce e consultas voltadas para análise de negócio.

![Resumo analítico do e-commerce](dashboard_sql.svg)

```mermaid
erDiagram
    CLIENTES ||--o{ PEDIDOS : realiza
    PEDIDOS ||--|{ ITENS_PEDIDO : possui
    PRODUTOS ||--o{ ITENS_PEDIDO : compoe
```

## Perguntas respondidas

- Qual é a receita mensal?
- Quais clientes geram mais receita?
- Quais categorias apresentam maior ticket médio?
- Qual é a participação de cada produto nas vendas?
- Quantos clientes voltam a comprar?

## Arquivos

- `schema.sql`: criação das tabelas e dados fictícios;
- `consultas.sql`: consultas analíticas comentadas.

## Competências demonstradas

Modelagem relacional, `JOIN`, agregações, CTEs, funções de janela e indicadores comerciais.

## Conclusões executivas

- O modelo separa clientes, pedidos, produtos e itens, evitando duplicação de atributos.
- As consultas permitem acompanhar receita mensal, clientes de maior valor e ticket por categoria.
- A identificação de clientes recorrentes cria uma base para análises de retenção.
- Uma evolução natural seria adicionar custos, margem, canais e status logísticos.

Todos os registros são fictícios e destinados exclusivamente à demonstração.

## Qualidade e documentação

Antes dos KPIs, execute `validacoes.sql`. O arquivo `DICIONARIO_DADOS.md` documenta as entidades, chaves e relações do modelo.
