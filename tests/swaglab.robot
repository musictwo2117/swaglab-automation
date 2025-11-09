*** Settings ***
Library     Browser
Library     String
Library     Collections
Resource    resources/common.resource

*** Variables ***
${username1}    standard_user
${username2}    locked_out_user
${username3}    problem_user
${username4}    performance_glitch_user
${username5}    error_user
${username6}    visual_user
@{working_usernames}        ${username1}      ${username4}     ${username6}                   

*** Test Cases ***
Successful Purchase Products
    FOR    ${id}    IN   @{working_usernames} 
        Open Swag lab website
        Login Swag lab    ${id}
        Add products to cart    add-to-cart-sauce-labs-bolt-t-shirt    add-to-cart-sauce-labs-onesie    add-to-cart-sauce-labs-fleece-jacket
        Checkout
        Logout Swag lab
        End Test
    END

Locked out user can not login
    Open Swag lab website
    Login Swag lab    ${username2}
    Get Text          xpath=//*[@data-test='error']     ==     Epic sadface: Sorry, this user has been locked out.
    End Test

Last name not editable for problem user
    Open Swag lab website
    Login Swag lab    ${username5}

    Add products to cart    add-to-cart-sauce-labs-backpack
    Click                   id=checkout

    Input information
    Get Text     id=last-name     ==    ${EMPTY}
    End Test

Check Price on cart
    Open Swag lab website
    Login Swag lab    ${username1}
    Add products to cart    add-to-cart-sauce-labs-bolt-t-shirt    add-to-cart-sauce-labs-onesie    add-to-cart-sauce-labs-fleece-jacket
    Click    id=checkout
    Input information
    Click     id=continue
    Check total    79.89
    End Test

Check sorting by price low to high
    Open Swag lab website
    Login Swag lab    ${username1}
    Sort product by options   lohi
    ${original_list}=    Get all product prices
    @{copy_list}=    Copy List    ${original_list}   

    Sort List    ${copy_list}
    Lists Should Be Equal    ${original_list}    ${copy_list}    msg=The list is not sorted low to high.
    End Test

Check sorting by price high to low
    Open Swag lab website
    Login Swag lab    ${username1}
    Sort product by options   hilo
    ${original_list}=    Get all product prices
    @{copy_list}=    Copy List    ${original_list}

    Sort List    ${copy_list}
    Reverse List    ${copy_list}
    Lists Should Be Equal    ${original_list}    ${copy_list}    msg=The list is not sorted high to low.
    End Test

 Check sorting by alphabet A to Z
    Open Swag lab website
    Login Swag lab    ${username1}   
    Sort product by options   az
    ${original_list}=    Get all product names
    @{copy_list}=    Copy List    ${original_list}

    Sort List    ${copy_list}
    Lists Should Be Equal    ${original_list}    ${copy_list}    msg=The list is not sorted A to Z.
    End Test

 Check sorting by alphabet Z to A
    Open Swag lab website
    Login Swag lab    ${username1}
    Sort product by options   za
    ${original_list}=    Get all product names
    @{copy_list}=    Copy List    ${original_list}

    Sort List    ${copy_list}
    Reverse List    ${copy_list}
    Lists Should Be Equal    ${original_list}    ${copy_list}    msg=The list is not sorted Z to A.
    End Test
