*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/web_keywords.robot
Suite Setup    Abrir Navegador
Suite Teardown    Fechar Navegador


*** Test Cases ***
Usuário realiza login com sucesso
    Clicar em Log in  qwert369    senha123
    Page Should Contain Element    id=logout2