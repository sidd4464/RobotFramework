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
    Create Webdriver    Chrome
    Go To   ${url}
    Sleep    10s

Close browser session
    Close Browser