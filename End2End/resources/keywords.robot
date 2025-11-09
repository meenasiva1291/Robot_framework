*** Settings ***
Library    SeleniumLibrary
Variables  C://Users//HP//Desktop//Robot_framework//End2End//variables//variables.py

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login With Valid Credentials
    Input Text    id:user-name    ${USER}
    Input Text    id:password     ${PASS}
    Click Button  id:login-button

Headless Incognito example
    ${chrome_options}=      Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()   sys, selenium.webdriver
        Call Method    ${chrome_options}    add_argument    --incognito
        Open Browser    ${url}      ${BROWSER}      options=${chrome_options}
        Sleep    2s
