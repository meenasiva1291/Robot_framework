#*** settings ***
#Library     SeleniumLibrary
#*** variables ***
#${URL}      https://www.saucedemo.com/
#${BROWSER}  chrome
#@{Users}    standard_user   locked_out_user     problem_user
#
#*** Test Cases ***
#Verify if Login page opens
#    Open Browser        ${URL}      ${BROWSER}
#    Title should be     Swag Labs
#    Close Browser
#*** Keywords ***

*** Settings ***
Library     SeleniumLibrary

*** Variables ***
#@{Users}    standard_user   problem_user    locked_out_user
&{Login}    username=standard_user  password=secret_sauce   url= https://www.saucedemo.com/

*** Test Cases ***
Login with multiple users
    Open Browser    https://www.saucedemo.com/  chrome
    FOR    ${user}    IN    @{Users}
        Input Text    id=user-name    ${user}
        Input Text    id=password    secret_sauce
        Click Button    id=login-button
        Sleep    1s
        Go To    https://www.saucedemo.com/
    END
    Close Browser

