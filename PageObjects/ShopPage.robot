*** Settings ***
Documentation    Resource file for the test cases
Library    SeleniumLibrary
Library    Collections


*** Variables ***


*** Keywords ***
Wait until the element is displayed
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}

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

