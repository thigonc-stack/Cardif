Feature: Cadastro de novo usuário
  Scenario: Usuário realiza cadastro com sucesso
    Given que o usuário acessa a página de cadastro
    When preenche os dados obrigatórios
    And clica em "Sign up"
    Then o sistema exibe mensagem de sucesso