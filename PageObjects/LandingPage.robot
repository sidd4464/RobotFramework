*** Settings ***
Documentation    Resource file for the test cases
Library    SeleniumLibrary


*** Variables ***


*** Keywords ***
Fill the login credentials
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Text    id:password    ${password}
    Click Element    id:terms

Click on the blinking link on the page to open new tab
    Click Element    xpath://a[contains(text(),'Free Access')]
    Sleep    5s

Click on the login button
    Click Button    id:signInBtn

Validate the message
    Element Text Should Be     ${errorMessageLogin}    Incorrect username/password.