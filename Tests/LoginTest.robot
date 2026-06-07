*** Settings ***

Resource    ../Resources/Variables.robot
Resource    ../Resources/CommonKeywords.robot

Resource    ../Pages/HomePage.robot
Resource    ../Pages/LoginPage.robot

Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

RBF002 - Connexion Valide

    Open Login Page
    Login    ${EMAIL}    ${PASSWORD}
    Verify Login Success


RBF003 - Connexion Invalide

    Open Login Page
    Login    ${FAUX_EMAIL}    ${FAUX_PASSWORD}
    Verify Login Failed