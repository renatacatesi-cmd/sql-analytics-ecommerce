# Dicionário de dados

| Entidade | Finalidade | Chave principal | Relações |
|---|---|---|---|
| clientes | Cadastro e segmentação de compradores | id_cliente | pedidos |
| pedidos | Evento comercial e situação da compra | id_pedido | clientes e itens_pedido |
| produtos | Catálogo, categoria e preço | id_produto | itens_pedido |
| itens_pedido | Quantidade e valor de cada item | id_pedido + id_produto | pedidos e produtos |

Antes dos KPIs, execute `validacoes.sql` para testar integridade referencial, valores inválidos e duplicidades.
