*** Settings ***

Resource    ../Resources/Variables.robot
Resource    ../Resources/CommonKeywords.robot

Resource    ../Pages/HomePage.robot
Resource    ../Pages/RegisterPage.robot

Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

RBF001 - Inscription Nouveau Compte

    Open Register Page

    ${random}=    Generate Random String    4

    Fill Registration Form
    ...    ${FIRSTNAME}
    ...    ${LASTNAME}
    ...    test-${random}@yopmail.com
    ...    ${TELEPHONE}
    ...    ${PASSWORD}

    Select Newsletter Yes
    Accept Privacy Policy
    Click Continue
    Verify Registration Success