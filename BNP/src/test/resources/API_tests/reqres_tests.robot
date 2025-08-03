* Settings *
Library           HttpRequestLibrary
Suite Setup       Create Session    reqres    https://reqres.in/api

* Variables *
${BASE_URL}       https://reqres.in/api
${USER_ID}        2

* Test Cases *

Autenticação Incorreta - Sem Parâmetro
    [Tags]    negative
    ${response}=    POST On Session    reqres    /login    data={}
    Should Be Equal As Integers    ${response.status_code}    400
    Should Contain    ${response.body}    "Missing email or username"

Atualização de Usuário
    [Tags]    put
    ${data}=    Create Dictionary    name=Thiago    job=QA
    ${response}=    PUT On Session    reqres    /users/${USER_ID}    data=${data}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.body}    "updatedAt"

Criação de Novo Usuário
    [Tags]    post
    ${data}=    Create Dictionary    name=João    job=Developer
    ${response}=    POST On Session    reqres    /users    data=${data}
    Should Be Equal As Integers    ${response.status_code}    201
    Should Contain    ${response.body}    "id"

Busca de Usuário Único
    [Tags]    get
    ${response}=    GET On Session    reqres    /users/${USER_ID}
    Should Be Equal As Integers    ${response.status_code}    200
    Should Contain    ${response.body}    "data"

Exclusão de Usuário
    [Tags]    delete
    ${response}=    DELETE On Session    reqres    /users/${USER_ID}
    Should Be Equal As Integers    ${response.status_code}    204