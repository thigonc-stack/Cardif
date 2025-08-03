*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${URL}  https://demoblaze.com/
*** Keywords ***
Abrir Navegador
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Set Selenium Speed    0.5s

Fechar Navegador
    Close Browser

Acessar Página de Cadastro
    Click Element    id=signin2
    Wait Until Element Is Visible    id=sign-username

Preencher Dados de Cadastro
    [Arguments]    ${usuario}    ${senha}
    Input Text    id=sign-username    ${usuario}
    Input Text    id=sign-password    ${senha}

Clicar em Sign Up
    Click Button    xpath=//button[text()='Sign up']
    Sleep    1s
    Handle Alert    accept
    Wait Until Page Contains Element    id=logout2

Clicar em Log in
    Click Element    id=login2
    Sleep    1s
    [Arguments]    ${usuario}    ${senha}
    Input Text    id=loginusername    ${usuario}
    Input Text    id=loginpassword    ${senha}
    Click Button    xpath=//button[text()='Log in']

Buscar Produto
    [Arguments]    ${produto}
    Page Should Contain    ${produto}
    Click Link    ${produto}
    Page Should Contain    ${produto}

Adicionar Produto ao Carrinho
    Sleep    1s
    Click Link    xpath=//a[text()='Add to cart']
    Sleep    1s
    Handle Alert    accept

Acessar Carrinho
    Click Link    Cart
    Wait Until Page Contains Element    xpath=//button[text()='Place Order']

Remover Produto do Carrinho
    Click Link    xpath=//a[text()='Delete']
    Sleep    1s

Finalizar Compra
    Click Link    Cart
    Click Button    xpath=//button[text()='Place Order']
    Wait Until Element Is Visible    id=name
    Input Text    id=name    Teste Nome
    Input Text    id=country    Brasil
    Input Text    id=city    São Paulo
    Input Text    id=card    1234567890123456
    Input Text    id=month    12
    Input Text    id=year    2025
    Click Button    xpath=//button[text()='Purchase']
    Wait Until Page Contains Element    xpath=//h2[text()='Thank you for your purchase!']
    Click Button    xpath=//button[text()='OK']



Verificar Mensagem de Sucesso
    Alert Should Be Present
    Handle Alert    ACCEPT
     