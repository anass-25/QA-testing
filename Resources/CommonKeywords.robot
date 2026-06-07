*** Settings ***

Library    SeleniumLibrary

Resource   Variables.robot

*** Keywords ***

Open Application

    Open Browser    ${URL}    ${BROWSER}

    Maximize Browser Window

Close Application

    Close All Browsers