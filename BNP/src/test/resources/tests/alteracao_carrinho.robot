*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/web_keywords.robot
Suite Setup    Abrir Navegador
Suite Teardown    Fechar Navegador


*** Test Cases ***
Usuário altera itens no carrinho
    Clicar em Log in  qwert369    senha123
    Page Should Contain Element    id=logout2
    Buscar Produto  Samsung galaxy s6
    Adicionar Produto ao Carrinho
    Acessar Carrinho
    Remover Produto do Carrinho