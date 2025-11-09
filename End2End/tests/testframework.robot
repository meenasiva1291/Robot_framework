*** Settings ***
Library    SeleniumLibrary
Resource   C://Users//HP//Desktop//Robot_framework//End2End//resources//keywords.robot
Variables  C://Users//HP//Desktop//Robot_framework//End2End//variables//variables.py


*** Test Cases ***
Verify Successful Login
    Headless Incognito example
    Login With Valid Credentials
    Page Should Contain Element    class:inventory_list
    Log    Test started(html report)
    Log To Console    Show me in console(console window)