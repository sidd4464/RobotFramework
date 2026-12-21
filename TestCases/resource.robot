*** Settings ***
Documentation    Resource file for the test cases
Library    SeleniumLibrary

*** Variables ***
${invalid_username}    siddheshDeshpande
${invalid_password}    123456
${valid_username}     rahulshettyacademy
${valid_password}    Learning@830$3mK2
${url}    https://rahulshettyacademy.com/loginpagePractise/

*** Keywords ***
Open the browser with the website url
    ${options}=    Evaluate    selenium.webdriver.ChromeOptions()    modules=selenium.webdriver
    ${prefs}=    Create Dictionary    credentials_enable_service=${False}    profile.password_manager_enabled=${False}
    Call Method    ${options}    add_experimental_option    prefs    ${prefs}
    Create Webdriver    Chrome    options=${options}
    Go To    ${url}
    Sleep    5s

Close browser session
    Close Browser