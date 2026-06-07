*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${EMAIL_INPUT}       //*[@name='email']
${PASSWORD_INPUT}    //*[@name='password']
${LOGIN_BUTTON}      //input[@value='Login']

${WARNING_MESSAGE}   //div[contains(@class,'alert-danger')]

*** Keywords ***

Login

    [Arguments]    ${email}    ${password}

    Input Text       ${EMAIL_INPUT}      ${email}
    Input Text       ${PASSWORD_INPUT}   ${password}

    Click Element    ${LOGIN_BUTTON}

Verify Login Success

    Wait Until Page Contains
    ...    My Account
    ...    timeout=10s

Verify Login Failed

    Wait Until Element Is Visible
    ...    ${WARNING_MESSAGE}
    ...    timeout=10s

    Element Should Contain
    ...    ${WARNING_MESSAGE}
    ...    Warning