*** Settings ***
Documentation     TECHNICAL layer: checkout page.
Library           SeleniumLibrary
Resource          ..//locators.resource
Resource          browser.resource


*** Keywords ***
Confirm Shipping Details
    [Documentation]    Accepts the pre-filled shipping details with NEXT. If no NEXT button appears within 8 seconds,
    ...                a warning is logged and the test continues with the payment options.
    ${present}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${LOC_NEXT_BUTTON}    8s
    IF    ${present}
        Safe Click    ${LOC_NEXT_BUTTON}
    ELSE
        Log    NEXT button not found - continuing with payment options.    WARN
    END
Give Payment Details
    [Documentation]    Enters the payment details and submits the payment.
    [Arguments]    ${username}    ${password}
    Safe Input Text     ${LOC_SAFEPAY_USER}    ${username}
    Safe Input Text     ${LOC_SAFEPAY_PASS}    ${password}
    Log    Payment details entered for user: ${username} ${password}

Press Pay Now
    [Documentation]    Press payment button
    Safe Click    ${LOC_PAY_NOW_BUTTON}

Verify Order Confirmation
    [Documentation]    Verifies that the order has been confirmed.
    Wait Until Element Is Visible    ${TXT_ORDER_THANKS}    ${TIMEOUT}
    