Feature: Finalização de compra com sucesso
  Scenario: Usuário finaliza compra com sucesso
    Given que o usuário acessa o carrinho
    When clica em "Place Order" e preenche os dados
    Then o sistema confirma a compra
