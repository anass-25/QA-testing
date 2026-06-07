*** Settings ***

Resource    ../Resources/Variables.robot
Resource    ../Resources/CommonKeywords.robot

Resource    ../Pages/HomePage.robot
Resource    ../Pages/LoginPage.robot
Resource    ../Pages/SearchPage.robot
Resource    ../Pages/CartPage.robot

Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

RBF008 - Ajouter Produit Au Panier

    Delete All Cookies

    Open Login Page

    Login    ${EMAIL}    ${PASSWORD}

    Verify Login Success

    Open Search Page

    Search Product    ${PRODUCT}

    Click Search

    Verify Product Found

    Add Product To Cart

    Verify Cart Updated

RBF009 - Supprimer Produit Du Panier

    Delete All Cookies

    Open Login Page

    Login
    ...    ${EMAIL}
    ...    ${PASSWORD}

    Verify Login Success

    Open Search Page

    Search Product    ${PRODUCT}

    Click Search

    Add Product To Cart

    Open Cart

    Remove Product From Cart

    Verify Product Removed