Feature: Busca de produto
  Scenario: Usuário realiza busca de produto
    Given que o usuário está na página principal
    When digita o nome do produto
    Then o sistema exibe os resultados da busca
