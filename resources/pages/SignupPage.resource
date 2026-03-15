*** Settings ***
Documentation        Elementos e ações da página de cadastro

Library        Browser
Resource       ../env.resource

*** Keywords ***

Go to signup page

    # Início da sessão do navegador
    Go To    ${BASE_URL}/signup
    
    # Checkpoint certificando o fluxo correto
    Wait For Elements State    css=h1     visible    5
    Get Text                   css=h1     equal      Faça seu cadastro

Submit signup form
    [Arguments]    ${user}

    # Preenchimento do formulário
    Fill Text    id=name        ${user}[name]
    Fill Text    id=email       ${user}[email]
    Fill Text    id=password    ${user}[password]

    # Submissão do formulário
    Click        id=buttonSignup