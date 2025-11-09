*** Settings ***
Library     SeleniumLibrary


*** Variables ***
&{Login}    url=https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}  chrome

*** Test Cases ***
Login with username and password defined as environment variable
    Open Browser    ${Login.url}    ${BROWSER}
    Wait Until Element Is Visible    xpath=//input[@placeholder="Username"]  20s  %{ORANGEHRM_USER}
#    Input Text    xpath=//input[@placeholder="Username"]   %{ORANGEHRM_USER}
    Input Text    xpath=//input[@name="password"]    %{ORANGEHRM_PASSWORD}
    Click Button    xpath=//button[text()=' Login ']
    Wait Until Page Contains    Dashboard
#    Sleep    2s
#    Page Should Contain Element    xpath=//h6[text()='Dashboard']
#    Take Screenshot
    Close Browser




