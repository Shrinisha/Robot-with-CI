
*** Settings ***
Documentation     Scenario 2: Logs In and buys multiple products
Resource           ../resource/Business_Keywords/business_keywords.resource
Test Setup        The Shop Is Open And A Registered Customer Exists    ${USER_DATA}
Test Teardown     The Shop Is Closed
Test Tags         scenario2    purchase


*** Variables ***
${USER_DATA}      U_SECOND
${PRODUCT_SET}    P_TRIPLE

*** Test Cases ***
Customer buys Multiple Products
   # The Shopping Cart Is Empty
    Customer Selects And Adds Products To Cart    ${PRODUCT_SET}
    Shopping Cart Contains Exactly The Selected Products
    Cart Quantity Should Be Right    ${PRODUCT_SET}
    Customer Proceeds to Payment
    Customer Completes the Payment
    Customer Logs Out
