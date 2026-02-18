*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser To Login Page
Suite Teardown    Close Browser

*** Variables ***
${URL}           https://chiangmun.igovapp.com/Login
${BROWSER}       chrome
${LOGIN_BTN}     xpath=//button[contains(text(),'เข้าสู่ระบบด้วย LINE')]
${HISTORY_MENU}  xpath=//a[contains(text(),'ประวัติการตรวจสุขภาพ')]
${HISTORY_TABLE} xpath=//table
${EXPECTED_TEXT} ประวัติการตรวจสุขภาพ

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains    เข้าสู่ระบบ

Login With LINE
    Click Element    ${LOGIN_BTN}
    # ตรงนี้ถ้าเป็น real LINE OAuth อาจต้อง mock หรือ bypass
    Sleep    3s

Go To Health History
    Click Element    ${HISTORY_MENU}
    Wait Until Page Contains    ${EXPECTED_TEXT}

Verify Health History Displayed
    Element Should Be Visible    ${HISTORY_TABLE}

*** Test Cases ***
F02_TC1_View_Health_History
    [Documentation]    ตรวจสอบการแสดงประวัติการตรวจสุขภาพย้อนหลัง
    Login With LINE
    Go To Health History
    Verify Health History Displayed
