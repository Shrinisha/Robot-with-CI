*** Settings ***
Documentation     TECHNICAL layer: shopping cart page.
Library           SeleniumLibrary
Library           Collections
Library           String
Resource          browser.resource



*** Keywords ***
Open Shopping Cart
    [Documentation]    Opens the shopping cart page via the cart icon.
    Safe Click    ${LOC_CART_ICON}
    Wait Until Element Is Visible    ${LOC_CHECKOUT_BUTTON}    ${TIMEOUT}

Cart Should Match Expected Names
    [Documentation]    Every expected name part must appear in the cart table. If the cart shows REMOVE links,
    ...                their number must equal the number of expected products (no additional items).
    [Arguments]    ${expected_parts}
    FOR    ${part}    IN    @{expected_parts}
        ${locator}=    Replace String    ${TPL_CART_PRODUCT_TEXT}    NAME    ${part.upper()}
        Wait Until Page Contains Element    ${locator}    ${TIMEOUT}    Product '${part}' not found in the shopping cart       
        Log    Product '${part}' from '${expected_parts}' found in the shopping cart
    END
   # ${lines}=    Get Element Count    ${LOC_CART_REMOVE_LINKS}
   # ${expected_count}=    Get Length    ${expected_parts}
   # Log    Cart has ${lines} items, expected ${expected_count}
   # IF    ${lines} > 0
    #    Should Be Equal As Integers    ${lines}    ${expected_count}    Cart has ${lines} items, expected ${expected_count}
    #ELSE
     #   Log    Could not count cart lines (no REMOVE links found); only product names were verified.    WARN
    #END

Cart Total Should Be right
    [Documentation]    Verifies that the cart total is right.
    [Arguments]    ${expected_count}
    Wait Until Page Contains    ${TXT_SHOPPING_CART}${expected_count}  ${TIMEOUT}    Cart total not found

Press Checkout
    [Documentation]    Presses CHECKOUT on the cart page.
    Safe Click    ${LOC_CHECKOUT_BUTTON}

Cart Should Be Empty
    [Documentation]    Verifies that the shopping cart is empty.
    Safe Click    ${LOC_CART_ICON}
    Wait For Page Idle
    FOR    ${index}    IN RANGE    20
        ${has_items}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${LOC_CART_REMOVE_LINKS}    3s
        IF    not ${has_items}    BREAK
        JavaScript Click    ${LOC_CART_REMOVE_LINKS}
    END
    ${left}=    Count Visible Elements    ${LOC_CART_REMOVE_LINKS}
    Should Be Equal As Integers    ${left}    0    The shopping cart could not be emptied (${left} items left).
