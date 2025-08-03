Feature: Alteração de itens no carrinho
  Scenario: Usuário altera itens no carrinho
    Given que o usuário acessa o carrinho
    When remove um item
    Then o item é removido com sucesso