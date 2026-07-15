*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}           Chrome
${DELAY}             10

*** Keywords ***
Open POS Application
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    
    Open Browser    https://pos.ramoo.id    ${BROWSER}
    Set Selenium Implicit Wait    ${DELAY}
    Maximize Browser Window

Close POS Application
    Close Browser

Wait For Page To Load
    Wait For Condition    return document.readyState === "complete"