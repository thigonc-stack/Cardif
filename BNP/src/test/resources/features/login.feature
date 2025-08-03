Feature: Login com sucesso
  Scenario: Usuário realiza login com sucesso
    Given que o usuário acessa a página de login
    When informa usuário e senha válidos
    And clica em "Log in"
    Then o sistema autentica e exibe a página principal