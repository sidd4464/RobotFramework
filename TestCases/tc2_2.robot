*** Settings ***
Documentation    test to validate the login functionality
Library    SeleniumLibrary
Library    Collections
Library    String
Library    ../customLibraries/Shop.py
Test Setup    Open the browser with the website url
#Test Teardown    Close browser session
Resource        resource.robot

*** Variables ***
${errorMessageLogin}    css:.alert-danger
${proto_commerce_text}    xpath://*[contains(text(),'ProtoCommerce Home')]
${items}=    iphone X    Samsung Note 8

*** Test Cases ***

Validate Tab Switching
    Click on the blinking link on the page to open new tab
    Verify that the user is switched to new tab
    Fetch the email address from the new tab
    Use the fetched email address to fill the details

Validate Login Form and Switch Window Functionality
    Fill the login details and select user option
    Click on the login button

Validate Valid Login Functionality
    Fill the login credentials    ${valid_username}    ${valid_password}
    Click on the login button
    Wait until the element is displayed    ${proto_commerce_text}
    Validate the mobile phone list on the page
    Add Items To Cart And Checkout    ${items}
    Sleep    10s



*** Keywords ***
Click on the blinking link on the page to open new tab
    Click Element    xpath://a[contains(text(),'Free Access')]
    Sleep    5s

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
    #Log To Console    ${email}

Use the fetched email address to fill the details
    Switch Window    MAIN
    Get Title
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    Input Text    id:username    ${email}
    Sleep    10s

Fill the login details and select user option
    Input Text    id:username    rahulshettyacademy
    Input Text    id:password    Learning@830$3mK2
    Click Element    xpath://input[@value='user']
    Wait Until Element Is Visible    css:.modal-body
    Click Button        id:okayBtn
    Click Button        id:okayBtn
    Wait Until Element Is Not Visible    css:.modal-body
    Select From List By Value    css:select.form-control    teach
    Click Element    css:#terms


Fill the login credentials
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Text    id:password    ${password}
    Click Element    id:terms

Click on the login button
    Click Button    id:signInBtn

Wait until the element is displayed
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}

Validate the message
    Element Text Should Be     ${errorMessageLogin}    Incorrect username/password.

Validate the mobile phone list on the page
    @{expected_List} =    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements} =        Get Webelements        css:h4.card-title
    @{actual_List} =     Create List
    FOR    ${element}    IN    @{elements}
        Log    ${element.text}
        Append To List    ${actual_list}    ${element.text}

    END
    Lists Should Be Equal    ${expected_List}    ${actual_List}

Select the mobile phone
    [Arguments]    ${mobile_name}
    ${elements} =        Get Webelements        css:h4.card-title
    ${index} =    Set Variable    1
    FOR    ${element}    IN    @{elements}
        Exit For Loop If    '${mobile_name}' == '${element.text}'
        ${index}=    Evaluate    ${index} + 1
    END
    Click Button    xpath:(//div[@class='card-footer']/button)[${index}]
            