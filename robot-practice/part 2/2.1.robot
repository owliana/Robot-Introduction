*** Settings ***
Library    SeleniumLibrary
*** Keywords ***
Opening browser
    Open Browser    http://suninjuly.github.io/get_attribute.html   Chrome
    Maximize Browser Window
*** Test Cases ***
Getting the number
    TRY
        Opening browser
        ${X}=   Get Element Attribute  id=treasure     valuex
        ${Y}=   Evaluate    str(math.log(abs(12*math.sin(int($X)))))   modules=math

        Input Text  id=answer   ${Y}
        Click Element   id=robotCheckbox
        Click Element   id=robotsRule
        Click Button    Submit

        ${alert}=    Handle Alert
        Log To Console    ${alert}
    EXCEPT
        Log To Console  Произошла ошибка
    FINALLY
        Close All Browsers
    END

Environment Variables
    Log To Console  %{USERNAME}
    Log To Console  %{TEMP}
    Log To Console  %{PATH}
