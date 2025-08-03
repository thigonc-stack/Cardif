Feature: Inclusão de produto no carrinho
  Scenario: Usuário inclui produto no carrinho
    Given que o usuário visualiza um produto
    When clica em "Add to cart"
    Then o produto é adicionado ao carrinho