*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/keywords/pos_keywords.robot
Resource    ../resources/variables/pos_variables.robot

Suite Setup       Log    Starting Authentication Test Suite
Suite Teardown    Close All Browsers
Test Setup        Navigate To Login Page
Test Teardown     Close POS Application

*** Test Cases ***
# UI Verification Test Cases

TC_AUTH_001 Verify Login Page Is Displayed Correctly
    [Documentation]    Verify all elements on the login page are displayed correctly
    [Tags]    authentication    smoke    ui
    Verify All Login Page Elements

TC_AUTH_002 Verify Page Title
    [Documentation]    Verify the browser tab title is "POS Ramoo"
    [Tags]    authentication    smoke    ui
    Verify Page Title

TC_AUTH_003 Verify Logo Is Displayed
    [Documentation]    Verify the Ramoo logo is visible on the login page
    [Tags]    authentication    ui
    Element Should Be Visible    ${LOGIN_LOGO}

TC_AUTH_004 Verify Username Input Field Exists
    [Documentation]    Verify the username input field is present and has correct placeholder
    [Tags]    authentication    ui
    Element Should Be Visible    ${INPUT_USERNAME}
    Verify Username Placeholder

TC_AUTH_005 Verify Password Input Field Exists
    [Documentation]    Verify the password input field is present and has correct placeholder
    [Tags]    authentication    ui
    Element Should Be Visible    ${INPUT_PASSWORD}
    Verify Password Placeholder

TC_AUTH_006 Verify Sign In Button Is Visible And Enabled
    [Documentation]    Verify the Sign In button is displayed and clickable
    [Tags]    authentication    ui
    Element Should Be Visible    ${BTN_SIGN_IN}
    Verify Sign In Button Is Enabled

TC_AUTH_007 Verify Forgot Password Link Is Visible
    [Documentation]    Verify the "Forgot your password?" link is displayed
    [Tags]    authentication    ui
    Element Should Be Visible    ${LINK_FORGOT_PASSWORD}

TC_AUTH_008 Verify Register Link Is Visible
    [Documentation]    Verify the "Daftar Sekarang" register link is displayed
    [Tags]    authentication    ui
    Element Should Be Visible    ${LINK_REGISTER}
    Verify Register Link Redirects Correctly

# Password Visibility Toggle Test Cases

TC_AUTH_009 Verify Password Is Masked By Default
    [Documentation]    Verify the password field type is "password" by default
    [Tags]    authentication    functional
    Verify Password Field Is Masked

TC_AUTH_010 Verify Toggle Password Visibility Shows Password
    [Documentation]    Verify clicking the eye icon shows the password in plain text
    [Tags]    authentication    functional
    Input Password    ${VALID_PASSWORD}
    Verify Password Field Is Masked
    Click Toggle Password Visibility
    Verify Password Field Is Unmasked

TC_AUTH_011 Verify Toggle Password Visibility Hides Password Again
    [Documentation]    Verify clicking the eye icon again hides the password
    [Tags]    authentication    functional
    Input Password    ${VALID_PASSWORD}
    Click Toggle Password Visibility
    Verify Password Field Is Unmasked
    Click Toggle Password Visibility
    Verify Password Field Is Masked

# Functional Login Test Cases

TC_AUTH_012 Verify Successful Login With Valid Credentials
    [Documentation]    Verify user can login with valid username and password
    [Tags]    authentication    smoke    functional    positive
    Submit Login    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Wait Until Element Is Not Visible    ${BTN_SIGN_IN}    ${DEFAULT_TIMEOUT}
    Verify URL Changed After Login

TC_AUTH_013 Verify Login Fails With Invalid Username
    [Documentation]    Verify login fails when entering an invalid username
    [Tags]    authentication    functional    negative
    Submit Login    ${INVALID_USERNAME}    ${VALID_PASSWORD}
    Verify User Is On Login Page

TC_AUTH_014 Verify Login Fails With Invalid Password
    [Documentation]    Verify login fails when entering an invalid password
    [Tags]    authentication    functional    negative
    Submit Login    ${VALID_USERNAME}    ${INVALID_PASSWORD}
    Verify User Is On Login Page

TC_AUTH_015 Verify Login Fails With Invalid Username And Password
    [Documentation]    Verify login fails when both credentials are invalid
    [Tags]    authentication    functional    negative
    Submit Login    ${INVALID_USERNAME}    ${INVALID_PASSWORD}
    Verify User Is On Login Page

# Empty Field Validation Test Cases

TC_AUTH_016 Verify Login Fails With Empty Username And Password
    [Documentation]    Verify login fails when both fields are empty
    [Tags]    authentication    functional    negative    validation
    Click Sign In Button
    Verify User Is On Login Page

TC_AUTH_017 Verify Login Fails With Empty Username
    [Documentation]    Verify login fails when username field is empty
    [Tags]    authentication    functional    negative    validation
    Input Password    ${VALID_PASSWORD}
    Click Sign In Button
    Verify User Is On Login Page

TC_AUTH_018 Verify Login Fails With Empty Password
    [Documentation]    Verify login fails when password field is empty
    [Tags]    authentication    functional    negative    validation
    Input Username    ${VALID_USERNAME}
    Click Sign In Button
    Verify User Is On Login Page

# Input Field Behavior Test Cases

TC_AUTH_019 Verify Username Field Accepts Input
    [Documentation]    Verify the username field accepts and displays user input
    [Tags]    authentication    functional
    Input Username    ${VALID_USERNAME}
    Verify Username Field Value    ${VALID_USERNAME}

TC_AUTH_020 Verify Password Field Accepts Input
    [Documentation]    Verify the password field accepts user input
    [Tags]    authentication    functional
    Input Password    ${VALID_PASSWORD}
    Verify Password Field Value    ${VALID_PASSWORD}

TC_AUTH_021 Verify Username Field Can Be Cleared And Refilled
    [Documentation]    Verify the username field can be cleared and filled with new data
    [Tags]    authentication    functional
    Input Username    ${VALID_USERNAME}
    Verify Username Field Value    ${VALID_USERNAME}
    Input Username    ${INVALID_USERNAME}
    Verify Username Field Value    ${INVALID_USERNAME}

# Navigation Test Cases

TC_AUTH_022 Verify Register Link Navigates To Registration Page
    [Documentation]    Verify clicking "Daftar Sekarang" navigates to the registration page
    [Tags]    authentication    functional    navigation
    Click Register Link
    ${windows}=    Get Window Handles
    ${window_count}=    Get Length    ${windows}
    Run Keyword If    ${window_count} > 1    Switch Window    NEW
    Location Should Contain    ramoo.id

TC_AUTH_023 Verify Logo Links To Ramoo Homepage
    [Documentation]    Verify clicking the logo navigates to ramoo.id homepage
    [Tags]    authentication    functional    navigation
    ${href}=    Get Element Attribute    ${LOGIN_LOGO}/ancestor::a    href
    Should Contain    ${href}    ramoo.id

# Security Test Cases

TC_AUTH_024 Verify Password Field Does Not Expose Value In Source
    [Documentation]    Verify the password input type is "password" ensuring the value is masked
    [Tags]    authentication    security
    Input Password    ${VALID_PASSWORD}
    Verify Password Field Is Masked

TC_AUTH_025 Verify Username And Password Fields Have Required Attribute
    [Documentation]    Verify both fields have the HTML required attribute
    [Tags]    authentication    security    validation
    ${username_required}=    Get Element Attribute    ${INPUT_USERNAME}    required
    ${password_required}=    Get Element Attribute    ${INPUT_PASSWORD}    required
    Should Not Be Equal    ${username_required}    ${NONE}
    Should Not Be Equal    ${password_required}    ${NONE}
