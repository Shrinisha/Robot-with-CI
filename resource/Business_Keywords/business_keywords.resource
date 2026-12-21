*** Settings ***
Documentation     This resource file contains business keywords for the application without technical application.
Library           Collections
Library           ${CURDIR}/../../libraries/TestData.py
Resource          ..//Technical_Keywords/catalog.resource
Resource          ..//Technical_Keywords/login.resource
Resource          ..//Technical_Keywords/cart.resource
Resource          ..//Technical_Keywords/checkout.resource

*** Variables ***
# Filled during a test by the keywords below (Set Test Variable). Declared here so editors/linters know them.
${CUSTOMER_USERNAME}    ${EMPTY}
${CUSTOMER_PASSWORD}    ${EMPTY}
@{SELECTED_PRODUCTS}

*** Keywords ***
The Shop is Open
    [Documentation]    Opens the application and verifies that the shop is open.
    Open Application

The Shop is Closed
    [Documentation]    Closes the application.
    Close Application

Customer Registers a new Account
    [Documentation]    Registers a new customer using the provided details in register.csv using the person data set user_data_id.
    [Arguments]    ${user_data_id}
    ${person}=    Read Csv Row    register.csv    ${user_data_id}
    ${username}=    Generate Unique Username
    ${email}=    Generate Unique Email    ${username}
    Register a new user
    Enter New User Details    ${person}    ${username}    ${email}
    Verify User Registration    ${username}
    Customer Logs Out
    Set Test Variable    ${CUSTOMER_USERNAME}    ${username}
    Set Test Variable    ${CUSTOMER_PASSWORD}    ${person}[password]

A Registered Customer Exists
    [Documentation]    Precondition: creates a customer from data set ``${user_data_id}`` that can log in afterwards.
    [Arguments]    ${user_data_id}
    ${person}=    Read Csv Row    register.csv    ${user_data_id}
    Set Test Variable    ${CUSTOMER_USERNAME}    ${PERSON}[username]
    Set Test Variable    ${CUSTOMER_PASSWORD}    ${person}[password]
    Customer Logs In with existing username and password    ${CUSTOMER_USERNAME}    ${CUSTOMER_PASSWORD}

The Shop Is Open And A Registered Customer Exists
    [Documentation]    Precondition for tests that start with "Log in": opens the shop and creates a customer.
    [Arguments]    ${user_data_id}
    The Shop Is Open
    A Registered Customer Exists    ${user_data_id}

Customer Logs In
    [Documentation]    Logs in a customer with registered credentials.
    Customer Logs In with existing username and password    ${CUSTOMER_USERNAME}    ${CUSTOMER_PASSWORD}
    Header Should Show User    ${CUSTOMER_USERNAME}

Customer Logs In with existing username and password
    [Documentation]    Logs in a customer with existing credentials.
    [Arguments]    ${username}    ${password}
    Enter Credentials And Submit    ${username}    ${password}

Cart Quantity Should Be Right
    [Documentation]    Verifies that the cart total is right
    [Arguments]    ${product_set_id}
    ${rows}=    Read Csv Rows    products.csv    ${product_set_id}
    ${expected_count}=    Get Length    ${rows}
    Log    Cart total should be ${expected_count}
    Cart Total Should Be right    ${expected_count}

Customer Selects And Adds Products To Cart
    [Documentation]    For every product of product set ``${product_set_id}`` (products.csv): opens its category,
    ...                selects the product and adds it to the cart. The selection is remembered for
    ...                `Shopping Cart Contains Exactly The Selected Products`.
    [Arguments]    ${product_set_id}
    ${rows}=    Read Csv Rows    products.csv    ${product_set_id}
    ${expected}=    Create List
    FOR    ${row}    IN    @{rows}
        Open Category    ${row}[category]
        Open Product    ${row}[product_name_contains]
        Add Open Product To Cart
        Append To List    ${expected}    ${row}[product_name_contains]
    END
    Set Test Variable    ${SELECTED_PRODUCTS}    ${expected}

Shopping Cart Contains Exactly The Selected Products
    [Documentation]    Opens the shopping cart and verifies that exactly the selected products - no more, no fewer - are in it.
    Open Shopping Cart
    Cart Should Match Expected Names    ${SELECTED_PRODUCTS}

Customer Proceeds to Payment
    [Documentation]    Proceeds to the payment page after adding products to the cart.
    Header Should Show User    ${CUSTOMER_USERNAME}
    Press Checkout
    Confirm Shipping Details 
    Give Payment Details     ${CUSTOMER_USERNAME}    ${CUSTOMER_PASSWORD}
      

Customer Completes the Payment
    [Documentation]    Completes the payment process and verifies the order confirmation.
    Press Pay Now
    Verify Order Confirmation

Customer Logs Out
    [Documentation]    Logs out the customer from the application.
    Logout User

Login with Invalid Credentials
    [Documentation]    Attempts to log in with invalid credentials and verifies the error message.
    [Arguments]    ${data_id}
    ${bad}=    Read Csv Row    Invalid_Login.csv    ${data_id}
    ${username}=    Set Variable    ${bad}[username]
    IF    $username == ''
        ${username}=    Set Variable    ${CUSTOMER_USERNAME}
    END
    Customer Logs In with existing username and password   ${username}    ${bad}[password]
    Verify Error Message    ${bad}[expected_error]

The Shopping Cart Is Empty
    [Documentation]    Opens the shopping cart and verifies that it is empty.
    Cart Should Be Empty