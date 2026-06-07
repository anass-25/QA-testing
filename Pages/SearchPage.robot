*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${SEARCH_INPUT}     //*[@id='input-search']
${SEARCH_BUTTON}    //*[@id='button-search']

${GRID_VIEW}        //*[@id='grid-view']
${LIST_VIEW}        //*[@id='list-view']

*** Keywords ***

Search Product

    [Arguments]    ${product}

    Input Text    ${SEARCH_INPUT}    ${product}

Select Category

    [Arguments]    ${category}

    Wait Until Element Is Visible    name=category_id

    Select From List By Label
    ...    name=category_id
    ...    ${category}

Click Search

    Click Element    ${SEARCH_BUTTON}

Verify Product Found

    Wait Until Page Contains
    ...    iMac
    ...    timeout=10s

Verify No Product Found

    Wait Until Page Contains
    ...    There is no product that matches the search criteria.
    ...    timeout=10s

Verify Grid View

    Element Should Be Visible
    ...    //button[@id='grid-view']

Switch To List View

    Click Element    ${LIST_VIEW}

Verify List View

    Element Should Be Visible
    ...    //button[@id='list-view']