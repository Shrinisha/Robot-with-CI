*** Settings ***
Documentation     Scenario 1: register a new customer, log in, buy ONE product, log out.
Resource           ../resource/Business_Keywords/business_keywords.resource
Test Setup        The Shop Is Open
Test Teardown     The Shop Is Closed
Test Tags         scenario1    purchase


*** Variables ***
${USER_DATA}      U_DEFAULT
${PRODUCT_SET}    P_SINGLE

*** Test Cases ***
Customer buys One product
    Customer Registers a new Account    ${USER_DATA}
    Customer Logs In
    Customer Selects And Adds Products To Cart    ${PRODUCT_SET}
    Shopping Cart Contains Exactly The Selected Products
    Customer Proceeds to Payment
    Customer Completes the Payment
    Customer Logs Out

