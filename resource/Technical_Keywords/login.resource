*** Settings ***
Documentation    This resource file contains technical keywords for the login and registration page.
Library           SeleniumLibrary
Resource         ../../config/settings.resource
Resource          browser.resource


*** Keywords ***
Open Login Dialog
    [Documentation]    Opens the sign-in dialog from the header. Retries, and does not click if the dialog is already open.
    Wait Until Keyword Succeeds    3x    1s    Open Login Dialog Once

Open Login Dialog Once
    [Documentation]    Single attempt used by `Open Login Dialog`.
    Wait For Page Idle
    ${already_open}=    Run Keyword And Return Status    Element Should Be Visible    ${LOC_LOGIN_USER}
    IF    not ${already_open}
        Safe Click    ${LOC_USER_MENU}
    END
    Wait Until Element Is Visible    ${LOC_LOGIN_USER}    6s

Enter Credentials And Submit
    [Documentation]    Enters the given username and password into the login form and submits it.
    [Arguments]    ${username}    ${password}    
    Open Login Dialog
    Safe Input Text                      ${LOC_LOGIN_USER}    ${username}
    Safe Input Text                  ${LOC_LOGIN_PASS}    ${password}
    Safe Click                      ${LOC_LOGIN_BUTTON}
    Sleep                           5s

Header Should Show User
    [Documentation]    Verifies that the header shows ``${username}`` as the logged-in user.
    [Arguments]    ${username}
    Wait Until Element Contains    ${LOC_LOGGED_IN_NAME}    ${username}    ${TIMEOUT}

Verify Error Message
    [Documentation]    Verifies that the login dialog shows an error containing ``${expected_message}``.
    [Arguments]    ${expected_error}
    Wait Until Page Contains   ${expected_error}    ${TIMEOUT}
    ${logged_in}=    Run Keyword And Return Status    Element Should Be Visible    ${LOC_LOGGED_IN_NAME}
    Should Not Be True    ${logged_in}    A customer is logged in although the credentials were invalid

Logout User
    [Documentation]    Logs out the currently logged-in user.
    Safe Click                      ${LOC_USER_MENU}
    Wait Until Element Is Visible   ${LOC_SIGN_OUT}   timeout=10s
    Safe Click                      ${LOC_SIGN_OUT}
    Wait Until Element Is Not Visible    ${LOC_LOGGED_IN_NAME}    ${TIMEOUT}


Close Login Page
    [Documentation]    Closes the browser
    Close Application

Register a new user
    [Documentation]    Navigates from the login dialog to the "Create account" form.
    Open Login Dialog
    Safe Click    ${LOC_CREATE_ACCOUNT}
    Wait Until Element Is Visible    ${LOC_REG_USER}    ${TIMEOUT}

Enter New User Details
    [Documentation]    Fills in the "Create account" form with the given user details and submits it.
    [Arguments]    ${person}    ${username}    ${email}    
    Safe Input Text                      name=usernameRegisterPage    ${username}
    Safe Input Text                      name=emailRegisterPage       ${email}
    Safe Input Text                  name=passwordRegisterPage    ${person}[password]
    Safe Input Text                  name=confirm_passwordRegisterPage    ${person}[password]
    Safe Input Text                      name=first_nameRegisterPage    ${person}[firstname]
    Safe Input Text                      name=last_nameRegisterPage       ${person}[lastname]
    Safe Input Text                        name=phone_numberRegisterPage    ${person}[phone_number]
    Select From List By Label       name=countryListboxRegisterPage    ${person}[country]
    Safe Input Text                        name=cityRegisterPage    ${person}[city]
    Safe Input Text                        name=addressRegisterPage       ${person}[address]
    Safe Input Text                        name=state_/_province_/_regionRegisterPage    ${person}[state]
    Safe Input Text                        name=postal_codeRegisterPage    ${person}[postal_code]
    Tick Agreement Checkbox
    Wait Until Element Is Enabled    ${LOC_REG_SUBMIT}    ${TIMEOUT}    REGISTER button stays disabled - a required field is invalid or empty (see screenshot).
    JavaScript Click    ${LOC_REG_SUBMIT}

Tick Agreement Checkbox
    [Documentation]    Ticks "I agree" (styled checkbox, so it is clicked via JavaScript if needed) and verifies it is selected.
    ${checked}=    Run Keyword And Return Status    Checkbox Should Be Selected    ${LOC_REG_AGREE}
    IF    not ${checked}
        ${element}=    Get WebElement    ${LOC_REG_AGREE}
        Execute Javascript    arguments[0].click();    ARGUMENTS    ${element}
    END
    Checkbox Should Be Selected    ${LOC_REG_AGREE}

Verify User Registration
    [Documentation]    Verifies that the user is logged in after registration.
    [Arguments]    ${username}
    Sleep     5s
    Wait Until Page Contains        ${username}





