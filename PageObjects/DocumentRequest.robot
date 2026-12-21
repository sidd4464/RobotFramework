*** Settings ***
Documentation    Resource file for the test cases
Library    SeleniumLibrary
Library    Collections
Library    String
Resource    ./LandingPage.robot
Resource    ../TestCases/resource.robot

*** Variables ***


*** Keywords ***
Verify that the user is switched to new tab
    Switch Window    NEW
    Element Text Should Be    css:h1    DOCUMENTS REQUEST

Fetch the email address from the new tab
    ${text}=         Get Text         css:p.red
    @{words}=        Split String     ${text}    at
    ${text_1}=       Get From List    ${words}    1
    @{text_2}=       Split String     ${text_1}
    ${email}=        Get From List    ${text_2}    0
    Set Global Variable    ${email}

Use the fetched email address to fill the details
    Switch Window    MAIN
    Get Title
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    LandingPage.Fill the login credentials    ${email}    ${valid_password}
    Sleep    10s
