*** Settings ***
Documentation     Negative login checks: wrong credentials must be rejected (data: data/Invalid_login.csv).
resource           ../resource/Business_Keywords/business_keywords.resource
Test Teardown     The Shop Is Closed
Test Tags         login    negative

*** Test Cases ***
Login Fails For Unknown User
    [Setup]    The Shop Is Open
    Login with Invalid Credentials    NEG_UNKNOWN_USER

Login Fails With Wrong Password For Registered Customer
    [Setup]    The Shop Is Open 
    Login with Invalid Credentials   NEG_WRONG_PASSWORD

