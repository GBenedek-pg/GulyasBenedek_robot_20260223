1. Kosár funkcionalitás
    Több termék hozzáadása
    Termék eltávolítása a kosárból
    Kosár tartalmának ellenőrzése


*** Settings ***
Library    Selenium2Library

*** Keywords ***
Login to Saucedemo mainpage
    Open Browser    https://www.saucedemo.com/    firefox
    Input Text    id:user-name    standard_user
    Input Password    id:password    secret_sauce
    Click Button    id:login-button


Verify Cart Item Count
    [Arguments]    ${expected_count}
    ${item_count}=    Get Element Count    class:cart_item
    Should Be Equal As Integers    ${item_count}    ${expected_count}

Add items to cart
    Click Element    id:add-to-cart-sauce-labs-backpack
    Click Element    id:add-to-cart-sauce-labs-bike-light
    Click Element    id:add-to-cart-sauce-labs-bolt-t-shirt

Verify Cart Item Price
     [Arguments]    ${expected_price}
    ${item_price}=    Get Text    class:inventory_item_price
    Should Be Equal As Strings    ${item_price}    ${expected_price}


*** Test Cases ***
Több termék hozzáadása
    Login to Saucedemo mainpage
    Add items to cart
    Element Text Should Be    class:shopping_cart_badge    3
    Click Element    class:shopping_cart_badge
    Verify Cart Item Count    3
    Page Should Contain    Sauce Labs Backpack
    Page Should Contain    Sauce Labs Bike Light
    Page Should Contain    Sauce Labs Bolt T-Shirt
    Sleep    2s
    Close Browser

Remove product from shopping cart
    Login to Saucedemo mainpage
    Add items to cart
    Element Text Should Be    class:shopping_cart_badge    3
    Click Element    class:shopping_cart_badge
    Verify Cart Item Count    3
    Page Should Contain    Sauce Labs Backpack
    Page Should Contain    Sauce Labs Bike Light
    Page Should Contain    Sauce Labs Bolt T-Shirt
    Click Element    id:remove-sauce-labs-backpack
    Page Should Contain    Sauce Labs Bike Light
    Page Should Contain    Sauce Labs Bolt T-Shirt
    Element Text Should Be    class:shopping_cart_badge    2
    Verify Cart Item Count    2
     Sleep    2s
    Close Browser

Check the product's price in shopping cart
    Login to Saucedemo mainpage
    Click Element    id:add-to-cart-sauce-labs-backpack
    Verify Cart Item Price    $29.99
     Sleep    2s
    Close Browser
