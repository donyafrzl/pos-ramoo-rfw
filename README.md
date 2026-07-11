# POS Ramoo - Robot Framework Test Automation

Automated test suite for the **[POS Ramoo](https://pos.ramoo.id)** Authentication page using **Robot Framework** with **SeleniumLibrary**.

---

## Project Structure

```text
pos-ramoo-rfw/
│
├── resources/
│   ├── common.robot                  # Global Setup & Teardown (Open/Close Browser)
│   ├── variables/
│   │   └── pos_variables.robot       # Locators, test data, expected values
│   └── keywords/
│       └── pos_keywords.robot        # Reusable action & verification keywords
│
├── tests/
│   └── pos_test_cases.robot          # Authentication test scenarios
│
├── .gitignore
└── README.md
```

### Architecture

The project follows **Clean Architecture** (Page Object Model concept):

| Layer | File | Responsibility |
|---|---|---|
| **Variables** | `pos_variables.robot` | Locators, test data, URLs, expected texts |
| **Keywords** | `pos_keywords.robot` | Reusable UI actions and verifications |
| **Test Cases** | `pos_test_cases.robot` | High-level behavior-driven scenarios |

---

## Prerequisites

- **Python** 3.8+
- **Google Chrome** (latest)
- **ChromeDriver** matching your Chrome version (or use `webdriver-manager`)

---

## Installation

### 1. Clone the repository

```bash
git clone <repository-url>
cd pos-ramoo-rfw
```

### 2. Create a virtual environment (recommended)

```bash
python -m venv venv
source venv/bin/activate        # macOS / Linux
# venv\Scripts\activate         # Windows
```

### 3. Install dependencies

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install webdriver-manager
```

### 4. Verify installation

```bash
robot --version
```

Expected output:

```
Robot Framework 7.x (Python 3.x.x on darwin)
```

---

## Configuration

### Test Credentials

Before running tests that require valid login, update the credentials in `resources/variables/pos_variables.robot`:

```robot
${VALID_USERNAME}               your_username
${VALID_PASSWORD}               your_password
```

> **Warning:** Never commit real credentials to version control. Use environment variables or a separate untracked config file for sensitive data.

### Browser Selection

The default browser is **Chrome**. To change it, edit `resources/common.robot`:

```robot
${BROWSER}           Chrome    # Options: Chrome, Firefox, Edge, Safari
```

---

## Running Tests

### Run all tests

```bash
robot tests/pos_test_cases.robot
```

### Run with custom output directory

```bash
robot --outputdir results tests/pos_test_cases.robot
```

### Run by tag

```bash
# Smoke tests only
robot --include smoke tests/pos_test_cases.robot

# UI verification tests
robot --include ui tests/pos_test_cases.robot

# Functional tests
robot --include functional tests/pos_test_cases.robot

# Negative tests
robot --include negative tests/pos_test_cases.robot

# Security tests
robot --include security tests/pos_test_cases.robot

# Navigation tests
robot --include navigation tests/pos_test_cases.robot

# Validation tests
robot --include validation tests/pos_test_cases.robot
```

### Exclude specific tags

```bash
# Run all except positive login tests (useful without valid credentials)
robot --exclude positive tests/pos_test_cases.robot
```

### Run a specific test case by name

```bash
robot --test "TC_AUTH_001 Verify Login Page Is Displayed Correctly" tests/pos_test_cases.robot
```

### Run with a different browser

```bash
robot --variable BROWSER:Firefox tests/pos_test_cases.robot
robot --variable BROWSER:Edge tests/pos_test_cases.robot
```

### Run in headless mode

```bash
robot --variable BROWSER:headlesschrome tests/pos_test_cases.robot
```

### Run with verbose logging

```bash
robot --loglevel DEBUG tests/pos_test_cases.robot
```

---

## Test Reports

After execution, Robot Framework generates three output files in the working directory (or `--outputdir` path):

| File | Description |
|---|---|
| `output.xml` | Machine-readable XML with full execution details |
| `log.html` | Detailed step-by-step execution log |
| `report.html` | High-level summary with pass/fail statistics |

Open the report in your browser:

```bash
open report.html        # macOS
# xdg-open report.html  # Linux
# start report.html     # Windows
```

---

## Test Coverage

### Authentication Page - 25 Test Cases

| Category | Count | Test IDs | Tags |
|---|---|---|---|
| UI Verification | 8 | TC_AUTH_001 - TC_AUTH_008 | `ui` |
| Password Toggle | 3 | TC_AUTH_009 - TC_AUTH_011 | `functional` |
| Functional Login | 4 | TC_AUTH_012 - TC_AUTH_015 | `functional`, `positive`/`negative` |
| Empty Field Validation | 3 | TC_AUTH_016 - TC_AUTH_018 | `negative`, `validation` |
| Input Behavior | 3 | TC_AUTH_019 - TC_AUTH_021 | `functional` |
| Navigation | 2 | TC_AUTH_022 - TC_AUTH_023 | `navigation` |
| Security | 2 | TC_AUTH_024 - TC_AUTH_025 | `security` |

### Tag Reference

| Tag | Description |
|---|---|
| `smoke` | Critical tests for quick validation |
| `ui` | UI element presence and display checks |
| `functional` | Feature behavior verification |
| `positive` | Valid/expected input scenarios |
| `negative` | Invalid/unexpected input scenarios |
| `validation` | Form field validation checks |
| `navigation` | Link and page navigation tests |
| `security` | Security-related verifications |

---

## Troubleshooting

### ChromeDriver version mismatch

```
SessionNotCreatedException: session not created: This version of ChromeDriver only supports Chrome version XX
```

**Fix:** Download the matching ChromeDriver from [Chrome for Testing](https://googlechromelabs.github.io/chrome-for-testing/) or install `webdriver-manager`:

```bash
pip install webdriver-manager
```

### Element not found / Timeout

```
ElementNotVisibleException: element not visible
```

**Fix:** Increase the timeout in `resources/variables/pos_variables.robot`:

```robot
${DEFAULT_TIMEOUT}              20s
```

### Browser not opening

Ensure the browser binary is in your system PATH, or specify the path explicitly in `common.robot`.
