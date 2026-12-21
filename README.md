# Robot Framework UI Tests

This repository contains browser-based UI tests built with Robot Framework and SeleniumLibrary. The tests exercise the Rahul Shetty Academy practice login page and the product cart flow.

## Requirements

- Python 3.10 or newer
- Google Chrome
- Robot Framework
- SeleniumLibrary
- DataDriver (for the data-driven login tests)

Install the Python dependencies with:

```powershell
python -m pip install robotframework robotframework-seleniumlibrary robotframework-datadriver
```

SeleniumLibrary uses Selenium Manager to manage ChromeDriver automatically in supported Selenium versions. Ensure Chrome is installed and available.

## Run the tests

Run all tests from the repository root:

```powershell
python -m robot TestCases
```

Run the valid login and cart test:

```powershell
python -m robot --test "Validate Valid Login Functionality" TestCases/tc2_2.robot
```

Run the data-driven login tests:

```powershell
python -m robot TestCases/tc_1.robot
```

Robot Framework writes `output.xml`, `log.html`, and `report.html` to the current directory by default. These generated files and local environment/IDE directories are excluded from Git.

## Project layout

```text
TestCases/
  resources/test_data.csv   Data rows for login tests
  resource.robot            Shared variables and browser keywords
  tc1.robot                 Data-driven login test suite
  tc2_2.robot               Login, tab-switching, and cart test suite
customLibraries/
  Shop.py                   Custom shopping/cart keyword library
```

## Notes

- Tests require network access to the practice site and a working Chrome browser.
- Login values used by the demo tests are defined in `TestCases/resource.robot`.
- Close the browser in test teardown when running suites repeatedly to avoid leaving browser sessions open.
