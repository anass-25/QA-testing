*** Settings ***

Resource    ../Resources/Variables.robot
Resource    ../Resources/CommonKeywords.robot

Resource    ../Pages/HomePage.robot
Resource    ../Pages/LoginPage.robot
Resource    ../Pages/SearchPage.robot

Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

RBF004 - Navigation Vers Search

    Open Login Page
    Login    ${EMAIL}    ${PASSWORD}
    Verify Login Success
    Open Search Page
    Location Should Contain    search


RBF005 - Recherche Produit Categorie Correspondante

    Open Login Page

    Login    ${EMAIL}    ${PASSWORD}

    Verify Login Success

    Open Search Page

    Search Product    ${PRODUCT}

    Click Search

    Verify Product Found


RBF006 - Recherche Produit Categorie Non Correspondante

    Open Login Page

    Login    ${EMAIL}    ${PASSWORD}

    Verify Login Success

    Open Search Page

    Search Product    ${INVALID_PRODUCT}

    Click Search

    Verify No Product Found

RBF007 - Affichage Grid Et List

    Open Login Page
    Login    ${EMAIL}    ${PASSWORD}
    Verify Login Success
    Open Search Page
    Search Product    Mac
    Click Search
    Verify Grid View
    Switch To List View
    Verify List View