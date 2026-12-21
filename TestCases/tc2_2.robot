*** Settings ***
Documentation    test to validate the login functionality
Library    SeleniumLibrary
Library    Collections
Library    String
Library    ../customLibraries/Shop.py
Test Setup    Open the browser with the website url
#Test Teardown    Close browser session
Resource        resource.robot
Resource    ../PageObjects/LandingPage.robot
Resource    ../PageObjects/ShopPage.robot
Resource    ../PageObjects/DocumentRequest.robot
Resource    ../PageObjects/ConfirmationPage.robot

*** Variables ***
${errorMessageLogin}    css:.alert-danger
${proto_commerce_text}    xpath://*[contains(text(),'ProtoCommerce Home')]
@{items}    iphone X    Samsung Note 8
${country}=    Ind
${SuccessMessage}=    Success! Thank you! Your order will be delivered in next few weeks :-).

*** Test Cases ***

Validate Tab Switching
    LandingPage.Click on the blinking link on the page to open new tab
    DocumentRequest.Verify that the user is switched to new tab
    DocumentRequest.Fetch the email address from the new tab
    DocumentRequest.Use the fetched email address to fill the details

Validate Login Form and Switch Window Functionality
    Fill the login details and select user option
    LandingPage.Click on the login button

Validate Successfull Login and checkout functionality
    LandingPage.Fill the login credentials    ${valid_username}    ${valid_password}
    LandingPage.Click on the login button
    Sleep    5s
    #Handle Alert
    ShopPage.Wait until the element is displayed    ${proto_commerce_text}
    ShopPage.Validate the mobile phone list on the page
    Sleep    3s
    Add Items To Cart And Checkout    ${items}
    Wait Until Keyword Succeeds    10s    500ms    ConfirmationPage.Verify that the added items are displayed on the Confirmation page    ${items}
    ConfirmationPage.Click on checkout button on the confirmation page
    ConfirmationPage.Enter the country name and select the country from the dropdown    ${country}
    Sleep    5s
    ConfirmationPage.Check the terms and conditions checkbox
    Sleep    2s
    ConfirmationPage.Click on the Purchase Button
    Sleep    2s
    ConfirmationPage.Validate that the Success Message is displayed on the page    ${SuccessMessage}



*** Keywords ***

    #Log To Console    ${email}


Fill the login details and select user option
    LandingPage.Fill the login credentials    rahulshettyacademy    Learning@830$3mK2
    Click Element    xpath://input[@value='user']
    Wait Until Element Is Visible    css:.modal-body
    Click Button        id:okayBtn
    Click Button        id:okayBtn
    Wait Until Element Is Not Visible    css:.modal-body
    Select From List By Value    css:select.form-control    teach
    Click Element    css:#terms





Wait until the element is displayed
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}



            