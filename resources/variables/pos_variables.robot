*** Variables ***
#URL
${BASE_URL}                     https://pos.ramoo.id
${REGISTER_URL}                 https://www.ramoo.id/login

# Authentication Page - Locators

${LOGIN_LOGO}                   xpath=//img[@alt='Ramoo Logo']
${LOGIN_HEADING}                xpath=//h3[text()='Welcome Back']
${LOGIN_SUBTITLE}               xpath=//p[text()='Sign in to your POS account']
${INPUT_USERNAME}               id=username
${INPUT_PASSWORD}               id=password
${BTN_SIGN_IN}                  xpath=//button[@type='submit' and contains(text(),'Sign In')]
${BTN_TOGGLE_PASSWORD}          xpath=//input[@id='password']/following-sibling::button
${LINK_FORGOT_PASSWORD}         xpath=//button[contains(text(),'Forgot your password?')]
${LINK_REGISTER}                xpath=//a[contains(text(),'Daftar Sekarang')]
${LABEL_USERNAME}               xpath=//label[@for='username']
${LABEL_PASSWORD}               xpath=//label[@for='password']
${LABEL_NO_ACCOUNT}             xpath=//p[contains(text(),'Belum punya akun?')]
${TOAST_NOTIFICATION}           xpath=//ol[contains(@class,'fixed')]

# Authentication Page - Test Data

${VALID_USERNAME}               %{VALID_USERNAME=}
${VALID_PASSWORD}               %{VALID_PASSWORD=}
${INVALID_USERNAME}             invaliduser
${INVALID_PASSWORD}             wrongpassword
${EMPTY_STRING}                 ${EMPTY}

# Authentication Page - Expected Texts

${EXPECTED_PAGE_TITLE}          POS Ramoo
${EXPECTED_HEADING}             Welcome Back
${EXPECTED_SUBTITLE}            Sign in to your POS account
${EXPECTED_USERNAME_LABEL}      Username or Email
${EXPECTED_PASSWORD_LABEL}      Password
${EXPECTED_USERNAME_PLACEHOLDER}    Enter your username or email
${EXPECTED_PASSWORD_PLACEHOLDER}    Enter your password

# Dashboard Page - Locators
${DASHBOARD_HEADING}            xpath=//h1[contains(text(),'Dashboard')]

# Timeout

${DEFAULT_TIMEOUT}              10s
