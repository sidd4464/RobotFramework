*** Settings ***
Documentation    test to validate the login functionality
Library    SeleniumLibrary
Library    Collections
Library    DataDriver    file=resources/test_data.csv     encoding=utf_8    dialect=excel
Test Setup    Open the browser with the website url
#Test Teardown    Close browser session
Test Template    Validate Login Functionality     
Resource        resource.robot


*** Variables ***
${errorMessageLogin}    css:.alert-danger
${proto_commerce_text}    xpath://*[contains(text(),'ProtoCommerce Home')]

*** Test Cases ***
Login to the application with username ${username} and password ${password}






*** Keywords ***
Validate Login Functionality
   [Arguments]    ${username}    ${password}
   Fill The Login Credentials    ${username}    ${password}
   Click On The Login Button
   Wait Until Element Is Visible    ${errorMessageLogin}
   Close Browser 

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

