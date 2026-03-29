*** Settings ***
Library    SeleniumLibrary
*** Test Cases ***
InputBoxTestCase
    Open Browser    https://www.amazon.in/    chrome
    Maximize Browser Window

    Wait Until Element Is Visible    id:twotabsearchtextbox
    Input Text    id:twotabsearchtextbox    iphone

    Sleep    2s

    ${elements}=    Get WebElements    xpath://div[@role='button']

    FOR    ${el}    IN    @{elements}
        ${text}=    Get Text    ${el}
        Log    ${text}

        IF    'iphone 17' in '${text}'
            Click Element    ${el}
            Exit For Loop
        END
    END
    
    sleep    2s
    Wait Until Element Is Visible    id:a-autoid-1    10s
    Click Element    id:a-autoid-1

    Sleep    2s
    Wait Until Element Is Visible    id:nav-cart-count    10s
    Click Element    id:nav-cart-count
    Sleep    2s

    Close Browser
