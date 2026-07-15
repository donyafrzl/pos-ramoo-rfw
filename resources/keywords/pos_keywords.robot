*** Settings ***
Library     SeleniumLibrary
Resource    ../common.robot
Resource    ../variables/pos_variables.robot

*** Keywords ***
# Navigation Keywords

Navigate To Login Page
    Open POS Application
    Wait For Page To Load
    Wait Until Element Is Visible    ${INPUT_USERNAME}    ${DEFAULT_TIMEOUT}

# Input Keywords

Input Username
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${INPUT_USERNAME}    ${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_USERNAME}
    Input Text    ${INPUT_USERNAME}    ${username}
    Textfield Should Contain    ${INPUT_USERNAME}    ${username}

Input Password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${INPUT_PASSWORD}    ${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_PASSWORD}
    Input Text    ${INPUT_PASSWORD}    ${password}
    Textfield Should Contain    ${INPUT_PASSWORD}    ${password}

Fill Login Form
    [Arguments]    ${username}    ${password}
    Input Username    ${username}
    Input Password    ${password}

# Action Keywords

Click Sign In Button
    Wait Until Element Is Visible    ${BTN_SIGN_IN}    ${DEFAULT_TIMEOUT}
    Click Button    ${BTN_SIGN_IN}

Click Toggle Password Visibility
    Wait Until Element Is Visible    ${BTN_TOGGLE_PASSWORD}    ${DEFAULT_TIMEOUT}
    Click Element    ${BTN_TOGGLE_PASSWORD}

Click Forgot Password Link
    Wait Until Element Is Visible    ${LINK_FORGOT_PASSWORD}    ${DEFAULT_TIMEOUT}
    Click Element    ${LINK_FORGOT_PASSWORD}

Click Register Link
    Wait Until Element Is Visible    ${LINK_REGISTER}    ${DEFAULT_TIMEOUT}
    Click Element    ${LINK_REGISTER}

Submit Login
    [Arguments]    ${username}    ${password}
    Fill Login Form    ${username}    ${password}
    Click Sign In Button

# Verification Keywords

Verify Login Page Is Displayed
    Wait Until Element Is Visible    ${LOGIN_LOGO}    ${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${LOGIN_HEADING}    ${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${LOGIN_SUBTITLE}    ${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${INPUT_USERNAME}    ${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${INPUT_PASSWORD}    ${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${BTN_SIGN_IN}    ${DEFAULT_TIMEOUT}

Verify Page Title
    Title Should Be    ${EXPECTED_PAGE_TITLE}

Verify Login Heading
    Element Text Should Be    ${LOGIN_HEADING}    ${EXPECTED_HEADING}

Verify Login Subtitle
    Element Text Should Be    ${LOGIN_SUBTITLE}    ${EXPECTED_SUBTITLE}

Verify Username Label
    Element Text Should Be    ${LABEL_USERNAME}    ${EXPECTED_USERNAME_LABEL}

Verify Password Label
    Element Text Should Be    ${LABEL_PASSWORD}    ${EXPECTED_PASSWORD_LABEL}

Verify Username Placeholder
    ${placeholder}=    Get Element Attribute    ${INPUT_USERNAME}    placeholder
    Should Be Equal    ${placeholder}    ${EXPECTED_USERNAME_PLACEHOLDER}

Verify Password Placeholder
    ${placeholder}=    Get Element Attribute    ${INPUT_PASSWORD}    placeholder
    Should Be Equal    ${placeholder}    ${EXPECTED_PASSWORD_PLACEHOLDER}

Verify All Login Page Elements
    Verify Login Page Is Displayed
    Verify Page Title
    Verify Login Heading
    Verify Login Subtitle
    Verify Username Label
    Verify Password Label
    Verify Username Placeholder
    Verify Password Placeholder
    Element Should Be Visible    ${BTN_TOGGLE_PASSWORD}
    Element Should Be Visible    ${LINK_FORGOT_PASSWORD}
    Element Should Be Visible    ${LINK_REGISTER}

Verify Password Field Is Masked
    ${type}=    Get Element Attribute    ${INPUT_PASSWORD}    type
    Should Be Equal    ${type}    password

Verify Password Field Is Unmasked
    ${type}=    Get Element Attribute    ${INPUT_PASSWORD}    type
    Should Be Equal    ${type}    text

Verify Username Field Value
    [Arguments]    ${expected_value}
    ${value}=    Get Element Attribute    ${INPUT_USERNAME}    value
    Should Be Equal    ${value}    ${expected_value}

Verify Password Field Value
    [Arguments]    ${expected_value}
    ${value}=    Get Element Attribute    ${INPUT_PASSWORD}    value
    Should Be Equal    ${value}    ${expected_value}

Verify Sign In Button Is Enabled
    Element Should Be Enabled    ${BTN_SIGN_IN}

Verify User Is On Login Page
    Location Should Contain    pos.ramoo.id
    Wait Until Element Is Visible    ${INPUT_USERNAME}    ${DEFAULT_TIMEOUT}

Verify Toast Notification Is Displayed
    Wait Until Element Is Visible    ${TOAST_NOTIFICATION}//li    ${DEFAULT_TIMEOUT}

Verify URL Changed After Login
    ${current_url}=    Get Location
    Should Not Be Equal    ${current_url}    ${BASE_URL}
    Wait Until Element Is Visible    ${DASHBOARD_HEADING}     ${DEFAULT_TIMEOUT}

Verify Register Link Redirects Correctly
    ${href}=    Get Element Attribute    ${LINK_REGISTER}    href
    Should Be Equal    ${href}    ${REGISTER_URL}
