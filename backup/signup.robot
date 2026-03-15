*** Settings ***
Documentation        Cenários de testes de cadastro de usuários

Resource    ../resources/base.resource

Test Setup       Start Session
Test Teardown    Take Screenshot

*** Test Cases ***
Deve poder cadastrar um novo usuário

    ${user}        Create Dictionary    
    ...    name=Guilherme Soares    
    ...    email=guisoares@email.com    
    ...    password=gui123

    # Utilizando a keyword criada para exclusão do email da base de dados do MongoDB
    Remove user from database   ${user}[email]

    Go to signup page
    Submit signup form    ${user}
    Notice should be      Boas vindas ao Mark85, o seu gerenciador de tarefas.

Não deve permitir o cadastro com email duplicado

    [Tags]    dup

    ${user}        Create Dictionary    
    ...    name=Fulano de Tal    
    ...    email=fulano@example.com     
    ...    password=detal123

    #Palavra-chave que vai  garantir a duplicidade antes de iniciar o teste (pŕe-condição para o teste)
    Remove user from database    ${user}[email] # Se houve manipulação de informação no BD, haverá deleção da massa de teste e será recriado com o Insert
    Insert user from database    ${user}


    Go to signup page
    Submit signup form    ${user}
    Notice should be      Oops! Já existe uma conta com o e-mail informado.


Campos Obrigatórios

    [Tags]    required 

    ${user}    Create Dictionary    
    ...    name=${EMPTY}    
    ...    email=${EMPTY}    
    ...    password=${EMPTY}

    Go to signup page
    Submit signup form    ${user}

    Alert should be    Informe seu nome completo
    Alert should be    Informe seu e-email
    Alert should be    Informe uma senha com pelo menos 6 digitos

Não deve cadastrar com email incorreto

    [Tags]    inv_email

    ${user}    Create Dictionary    
    ...    name=Carlos Rico    
    ...    email=carlosrico.com.br    
    ...    password=123456

    Go to signup page
    Submit signup form    ${user}

    Alert should be       Digite um e-mail válido

Não deve cadastrar com senha muito curta

    [Tags]    temp

    @{password_list}    Create List    1    12    123    1234    12345

    FOR    ${password}    IN    @{password_list}
        ${user}    Create Dictionary    
        ...    name=Fernando Papito  
        ...    email=papito@gmail.com.br    
        ...    password=${password}

        Go to signup page
        Submit signup form    ${user}

        Alert should be       Informe uma senha com pelo menos 6 digitos
    END

Não deve cadastrar com senha 1 dígito


    [Tags]    short_pass
    [Template]
    Short Password    1

Não deve cadastrar com senha 2 dígitos

    [Tags]    short_pass
    [Template]
    Short Password    12

Não deve cadastrar com senha 3 dígitos

    [Tags]    short_pass
    [Template]
    Short Password    123

Não deve cadastrar com senha 4 dígitos

    [Tags]    short_pass
    [Template]
    Short Password    1234

Não deve cadastrar com senha 5 dígitos

    [Tags]    short_pass
    [Template]
    Short Password    12345

*** Keywords ***
Short Password
    [Arguments]    ${short_pass}
    [Tags]    short_pass

    ${user}    Create Dictionary    
    ...    name=Carlos Rico    
    ...    email=carlosrico@email.com.br    
    ...    password=${short_pass}

    Go to signup page
    Submit signup form    ${user}

    Alert should be       Informe uma senha com pelo menos 6 digitos





