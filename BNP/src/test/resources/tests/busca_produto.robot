*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/web_keywords.robot
Suite Setup    Abrir Navegador
Suite Teardown    Fechar Navegador


*** Test Cases ***
Usuário realiza busca de produto
    Clicar em Log in  qwert369    senha123
    Page Should Contain Element    id=logout2
    Buscar Produto  Samsung galaxy s6
    