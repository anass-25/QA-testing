*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***

${FIRSTNAME_INPUT}    //*[@name='firstname']
${LASTNAME_INPUT}     //*[@name='lastname']
${EMAIL_INPUT}        //*[@name='email']
${PHONE_INPUT}        //*[@name='telephone']
${PASSWORD_INPUT}     //*[@name='password']
${CONFIRM_INPUT}      //*[@name='confirm']

${NEWSLETTER_YES}     //input[@name='newsletter' and @value='1']
${NEWSLETTER_NO}      //input[@name='newsletter' and @value='0']

${AGREE_CHECKBOX}     //input[@name='agree']
${CONTINUE_BUTTON}    //input[@type='submit']

*** Keywords ***

Fill Registration Form

    [Arguments]
    ...    ${firstname}
    ...    ${lastname}
    ...    ${email}
    ...    ${phone}
    ...    ${password}

    Input Text    ${FIRSTNAME_INPUT}    ${firstname}
    Input Text    ${LASTNAME_INPUT}     ${lastname}
    Input Text    ${EMAIL_INPUT}        ${email}
    Input Text    ${PHONE_INPUT}        ${phone}
    Input Text    ${PASSWORD_INPUT}     ${password}
    Input Text    ${CONFIRM_INPUT}      ${password}

Select Newsletter Yes

    Click Element    ${NEWSLETTER_YES}

Select Newsletter No

    Click Element    ${NEWSLETTER_NO}

Accept Privacy Policy

    Click Element    ${AGREE_CHECKBOX}

Click Continue

    Click Element    ${CONTINUE_BUTTON}

Verify Registration Success

    Wait Until Element Is Visible
    ...    //h1[contains(text(),'Your Account Has Been Created!')]

    Element Should Contain
    ...    //h1[contains(text(),'Your Account Has Been Created!')]
    ...    Your Account Has Been Created!