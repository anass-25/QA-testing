*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${MY_ACCOUNT}     //a[@title='My Account']
${LOGIN_LINK}     //a[contains(text(),'Login')]
${REGISTER_LINK}  //a[contains(text(),'Register')]
${SEARCH_ICON}    //button[@class='btn btn-default btn-lg']

*** Keywords ***

Open Login Page

    Click Element    ${MY_ACCOUNT}
    Click Element    ${LOGIN_LINK}

Open Register Page

    Click Element    ${MY_ACCOUNT}
    Click Element    ${REGISTER_LINK}

Open Search Page

    Click Element    ${SEARCH_ICON}