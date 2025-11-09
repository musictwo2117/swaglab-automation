*** Settings ***
Library    Browser
Library    String
Library    Collections

*** Variables ***
${BROWSER}      chromium
${HEADLESS}     false
${password}     secret_sauce

*** Keywords ***
Open Swag lab website
    New Browser    browser=${BROWSER}    headless=${HEADLESS}
    New Context    locale=en-GB
    New Page       https://www.saucedemo.com/

Login Swag lab
    [Arguments]    ${username}
    
    Fill Text    id=user-name    ${username} 
    Fill Text    id=password     ${password} 
    Click        id=login-button


Add products to cart
    [Arguments]    @{product-ids}

    FOR    ${product}    IN    @{product-ids}
        Click    id=${product}
    END
    
    ${count}=       Get Length           ${product-ids}
    ${countStr}=    Convert To String    ${count}

    Get Text    xpath=//span[@data-test='shopping-cart-badge']    ==    ${countStr}
    Click       id=shopping_cart_container

Checkout
    Click    id=remove-sauce-labs-bolt-t-shirt
    Click    id=checkout

    Input information
    Click        id=continue
    Click        id=finish
    Get Text     xpath=//h2[@data-test='complete-header']     ==     Thank you for your order!

Sort product by options
    [Arguments]    ${options}
    Select Options By  xpath=//*[@data-test='product-sort-container']     value    ${options}

Get all product prices
    @{product}=    Get Elements    xpath=//*[@data-test='inventory-item-price']
    @{list}=    Create List

    FOR    ${item}    IN    @{product}
        ${price}=    Get Text     ${item}
        ${num}=    Remove String    ${price}    $
        ${original}=    Convert To Number    ${num}
        Append To List    ${list}    ${original}
    END
    RETURN    ${list}

Get all product names
    @{product}=    Get Elements    xpath=//*[@data-test='inventory-item-name']
    @{list}=    Create List

    FOR    ${item}    IN    @{product}
        ${name}=    Get Text    ${item}
        Append To List    ${list}    ${name}
    END
    RETURN    ${list}

Input information
    Fill Text    id=first-name    Miw
    Fill Text    id=last-name     Tester
    Fill Text    id=postal-code   10200

Check total
    [Arguments]    ${total}

    ${total_on_page}=    Get Total
    Should Be Equal    ${total_on_page}    ${total}

Get Total
    ${text}=    Get Text    xpath=//*[@data-test='total-label']
    Should Start With    ${text}    Total: $
    ${num}=    Remove String    ${text}    Total: $
    RETURN    ${num}

Logout Swag lab
    Click    id=back-to-products
    Click    id=react-burger-menu-btn
    Click    id=logout_sidebar_link

End Test
    Close Context
    Close Browser
