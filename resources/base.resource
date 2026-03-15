*** Settings ***

Library    libs/database.py
Library    Browser
Library    JSONLibrary

Resource    env.resource
Resource    pages/SignupPage.resource
Resource    pages/LoginPage.resource
Resource    pages/TaskCreatePage.resource
Resource    pages/TasksPage.resource

Resource    pages/components/Notice.resource
Resource    pages/components/Alert.resource
Resource    pages/components/Header.resource

Resource    services.resource

*** Keywords ***

Start Session

    New Browser    browser=${BROWSER}    headless=false
    New Page       ${BASE_URL}

#Helpers
Get fixture

    [Arguments]    ${file_name}    ${scenario}

    ${data}    Load Json From File    
    ...    ${EXECDIR}/resources/fixtures/${file_name}.json

    RETURN    ${data}[${scenario}]

Reset user from database
    [Arguments]    ${user}

    Clean user from database    ${user}[email]
    Insert user from database   ${user}

Creat a new task from API
    [Arguments]    ${data}

    ${token}    POST user session    ${data}[user]    # <--- Você captura o que ela entregou
    POST a new task      ${data}[task]    ${token}    # <--- Agora o VS Code vê de onde veio!

Do login
    [Arguments]    ${user}

    Submit login form            ${user}
    User should be logged in     ${user}[name] 
