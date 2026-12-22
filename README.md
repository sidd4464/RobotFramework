# Robot Framework Tests

This repository contains UI and API tests built with Robot Framework. The UI tests use SeleniumLibrary to exercise the Rahul Shetty Academy practice login page and product cart flow. The API tests use RequestsLibrary.

## Requirements

- Python 3.10 or newer
- Google Chrome
- Robot Framework
- SeleniumLibrary
- DataDriver (for the data-driven login tests)
- RequestsLibrary (for the API tests)

Install the Python dependencies with:

```powershell
python -m pip install robotframework robotframework-seleniumlibrary robotframework-datadriver robotframework-requests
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

Run the API tests:

```powershell
python -m robot TestCases/tc_3.robot
```

Robot Framework writes `output.xml`, `log.html`, and `report.html` to the current directory by default. These generated files and local environment/IDE directories are excluded from Git.

## Project layout

```text
TestCases/
  resources/test_data.csv   Data rows for login tests
  resource.robot            Shared variables and browser keywords
  tc_1.robot                Data-driven login test suite
  tc2_2.robot               Login, tab-switching, and cart test suite
  tc_3.robot                API test suite
customLibraries/
  Shop.py                   Custom shopping/cart keyword library
.github/workflows/
  UI_tests.yaml             UI test workflow
  API_tests.yaml            API test workflow
```

## Notes

- Tests require network access to the practice site and a working Chrome browser.
- Login values used by the demo tests are defined in `TestCases/resource.robot`.
- Close the browser in test teardown when running suites repeatedly to avoid leaving browser sessions open.


## GitHub Actions

The `Robot Framework Tests` workflow runs `TestCases/tc2_2.robot`, and the API workflow runs `TestCases/tc_3.robot`. Both workflows run on pushes, pull requests, and manual dispatches.

To view reports, open the completed run under **Actions**, download the corresponding artifact (`robot-results` for UI tests or `api-test-results` for API tests), then open `report.html` or `log.html` from the downloaded files. The artifact also includes `output.xml`.
