*** Settings ***
Documentation     TECHNICAL layer: browsing categories and products, adding products to the cart.
Library           SeleniumLibrary
Library           String
Resource          browser.resource

*** Keywords ***
    
Open Category
    [Documentation]    Goes to the start page (without reloading, so the login is kept) and opens a product category (SPEAKERS, TABLETS, HEADPHONES, LAPTOPS, MICE).
    [Arguments]    ${category}
    # Navigate inside the single-page app. A full reload (Go To) would log the customer out.
    Execute Javascript    window.location.hash = '#/';
    Wait For Page Idle
    ${locator}=    Replace String    ${TPL_CATEGORY_TILE}    CATEGORY    ${category.lower()}
    Safe Click    ${locator}

Open Product
    [Documentation]    Opens the product whose name contains ``${name_part}`` (case-insensitive) from the open category.
    [Arguments]    ${name_part}
    ${locator}=    Replace String    ${TPL_PRODUCT_LINK}    NAME    ${name_part.upper()}
    Safe Click    ${locator}
    Wait Until Element Is Visible    ${LOC_PRODUCT_TITLE}    ${TIMEOUT}

Add Open Product To Cart
    [Documentation]    Presses ADD TO CART on the product page and returns the product title.
    ${title}=    Get Text    ${LOC_PRODUCT_TITLE}
    Safe Click    ${LOC_ADD_TO_CART}
    Wait For Page Idle
    Sleep    5s    # wait for the cart to update (no loader is shown)
    RETURN    ${title}

