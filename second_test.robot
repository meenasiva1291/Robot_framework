*** Settings ***
Library     SeleniumLibrary

*** Variables ***
&{Login}    username=standard_user  password=secret_sauce   url= https://www.saucedemo.com/
${BROWSER}  chrome

*** Test Cases ***
Login with Dictionary
    Open Browser    ${Login.url}    ${BROWSER}
    Input Text    id=user-name    ${Login['username']}
    Input Text    id=password    ${Login['password']}
    Click Button    id=login-button
    Sleep    1s
    Page Should Contain Element    xpath=//div[@class='inventory_list']
    Capture Element Screenshot    xpath=//div[@class='inventory_list']

    Close Browser



