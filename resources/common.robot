*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}           Chrome
${DELAY}             10

*** Keywords ***
Open POS Application
    Open Browser    https://pos.ramoo.id    ${BROWSER}
    Set Selenium Speed    ${DELAY}
    Maximize Browser Window

Close POS Application
    Close Browser

Wait For Page To Load
    Wait For Condition    return document.readyState === "complete"