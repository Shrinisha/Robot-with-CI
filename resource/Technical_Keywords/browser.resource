*** Settings ***
Documentation    This resource file contains technical keywords for the application.    
Library           SeleniumLibrary
Resource          ../../config/settings.resource
Resource          ..//locators.resource


*** Keywords ***
Open Application
    [Documentation]    Opens the application in a browser and maximizes the window.
        Open Browser    ${LOGIN_URL}    ${BROWSER}    options=add_argument("--headless=new");add_argument("--window-size=1920,1080");add_argument("--no-sandbox");add_argument("--disable-dev-shm-usage")
        Maximize Browser Window
    
    Set Selenium Timeout    ${TIMEOUT}
    Wait For Page Idle

Close Application
    [Documentation]    Closes the browser and ends the session.
    Close Browser

Safe Click
    [Documentation]    Clicks an element once it is visible and not covered by the loader. Retries up to 3 times.
    [Arguments]    ${locator}
    Wait Until Keyword Succeeds    3x    2s    Click When Ready    ${locator}

Click When Ready
    [Documentation]    Single click attempt used by `Safe Click`.
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Wait For Page Idle
    ${clicked}=    Run Keyword And Return Status    Click Element    ${locator}
    IF    not ${clicked}
        ${element}=    Get WebElement    ${locator}
        Execute Javascript    arguments[0].scrollIntoView({block: 'center'}); arguments[0].click();    ARGUMENTS    ${element}
    END

Wait For Page Idle
    [Documentation]    Waits until the loading animation of the single-page app has disappeared.
    Run Keyword And Ignore Error    Wait Until Element Is Not Visible    ${LOC_LOADER}    ${TIMEOUT}

Safe Input Text
    [Documentation]    Waits for a field, clears it and types ``${text}``.
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Clear Element Text    ${locator}
    Input Text    ${locator}    ${text}

Fill Optional Field
    [Documentation]    Types ``${text}`` into a field if it is visible within 3 seconds; otherwise logs a warning and continues.
    [Arguments]    ${locator}    ${text}
    ${present}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    3s
    IF    ${present}
        Safe Input Text    ${locator}    ${text}
    ELSE
        Log    Optional field not found, skipped: ${locator}    WARN
    END

JavaScript Click
    [Documentation]    Clicks an element directly via JavaScript (independent of screen position or overlays).
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    ${element}=    Get WebElement    ${locator}
    Execute Javascript    arguments[0].scrollIntoView({block: 'center'}); arguments[0].click();    ARGUMENTS    ${element}
    Wait For Page Idle

Count Visible Elements
    [Documentation]    Returns how many elements matching ``${locator}`` are actually visible on the page.
    [Arguments]    ${locator}
    ${elements}=    Get WebElements    ${locator}
    ${count}=    Set Variable    ${0}
    FOR    ${element}    IN    @{elements}
        ${shown}=    Execute Javascript    return arguments[0].offsetParent !== null;    ARGUMENTS    ${element}
        IF    ${shown}
            ${count}=    Evaluate    ${count} + 1
        END
    END
    RETURN    ${count}