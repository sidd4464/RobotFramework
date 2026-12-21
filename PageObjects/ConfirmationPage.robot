*** Settings ***
Documentation    Resource file for the test cases
Library    SeleniumLibrary
Library    Collections




*** Variables ***

${country_name}=    India

*** Keywords ***
Verify that the added items are displayed on the Confirmation page
    [Arguments]    ${items}
    @{elements} =        Get Webelements        css:h4.media-heading
    @{actual_List} =     Create List
    FOR    ${element}    IN    @{elements}
        Log    ${element.text}
        Append To List    ${actual_list}    ${element.text}

    END
    Lists Should Be Equal    ${items}    ${actual_List}

Click on checkout button on the confirmation page
    Click Button    css:.btn.btn-success

Enter the country name and select the country from the dropdown
    [Arguments]    ${country}
    Input Text    id:country    ${country}
    Sleep    15s
    Wait Until Element Is Visible    xpath://a[text()='${country_name}']
    Click Element    xpath://a[text()='${country_name}']

Check the terms and conditions checkbox
    Click Element    css:div.checkbox

Click on the Purchase Button
    Click Button    css:input[value='Purchase']

Validate that the Success Message is displayed on the page
    [Arguments]    ${SuccessMessage}
    Page Should Contain    ${SuccessMessage}