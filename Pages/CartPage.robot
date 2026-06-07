*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${ADD_TO_CART}      //button[contains(@onclick,'cart.add')]
${CART_TOTAL}       //span[@id='cart-total']
${SHOPPING_CART}    //a[@title='Shopping Cart']

${DELETE_PRODUCT}   //*[@id="content"]/form/div/table/tbody/tr[1]/td[4]/div/span/button[2]

*** Keywords ***

Add Product To Cart

    Click Button    ${ADD_TO_CART}

Verify Cart Updated

    Wait Until Element Is Visible
    ...    ${CART_TOTAL}

    Element Should Contain
    ...    ${CART_TOTAL}
    ...    1 item(s)

Open Cart

    Click Element    ${SHOPPING_CART}

Remove Product From Cart

    Click Element    ${DELETE_PRODUCT}

Verify Product Removed

    Wait Until Element Is Visible
    ...    ${CART_TOTAL}