*** Settings ***
Library     SeleniumLibrary

*** Variables ***
&{Login}    username=standard_user  password=secret_sauce   url= https://www.saucedemo.com/
${BROWSER}  chrome

*** Keywords ***
Open Browser and login to sauce demo url
    Open Browser    ${Login.url}    ${BROWSER}
    Maximize Browser Window

Login with valid credentials
    Input Text    id=user-name    %{SAUCE_USER}
    Input Text    id=password   %{SAUCE_PASSWORD}
    Click Button    id=login-button

Validation for successful login
    Page Should Contain Element    xpath=//div[@class='inventory_list']
    Capture Element Screenshot    xpath=//div[@class='inventory_list']

*** Test Cases ***
Login with username and password defined as environment variable
    Open Browser and login to sauce demo url  #using keyword
    Login with valid credentials  #using keyword
    Validation for successful login  #using keyword
    Close Browser
*** Settings ***
Library     SeleniumLibrary
#Suite Setup     Open Browser to login page
Suite Teardown  Close Browser

*** Variables ***
#@{Users}    standard_user   problem_user    locked_out_user
${user}     standard_user
${pass}     secret_sauce
${url}  https://www.saucedemo.com/
${BROWSER}  chrome

*** Keywords ***
Open Browser to login page
    Open Browser    ${url}    ${BROWSER}
    Maximize Browser Window

Login with valid credentials
    Input Text    id=user-name    ${user}
    Input Text    id=password    ${pass}
    Click Button    id=login-button


*** Test Cases ***
Headless Incognito example
    ${chrome_options}=      Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()   sys, selenium.webdriver
        Call Method    ${chrome_options}    add_argument    --incognito
        Open Browser    ${url}      ${BROWSER}      options=${chrome_options}
        Sleep    5s
#*** Test Cases ***#using environment variable hidden username and password
#Login with username and password defined as environment variable
##    Open Browser    ${Login.url}    ${BROWSER}
##    Input Text    id=user-name    %{SAUCE_USER}
##    Input Text    id=password   %{SAUCE_PASSWORD}
##    Click Button    id=login-button
#    Sleep    1s
#    Page Should Contain Element    xpath=//div[@class='inventory_list']
#    Capture Element Screenshot    xpath=//div[@class='inventory_list']
#
#    Close Browser



