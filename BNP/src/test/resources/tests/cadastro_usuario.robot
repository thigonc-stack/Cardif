*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/web_keywords.robot
Suite Setup    Abrir Navegador
Suite Teardown    Fechar Navegador

*** Test Cases ***
Usuário realiza cadastro com sucesso
    Acessar Página de Cadastro
    Preencher Dados de Cadastro    qwert369    senha123
    Clicar em Sign Up
    Verificar Mensagem de Sucesso