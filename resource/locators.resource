*** Settings ***
Documentation     All UI locators of the Advantage Online Shopping application in ONE place.
...               If the application changes, only this file needs to be adjusted.

*** Variables ***
# --- Header / navigation ---
${LOC_USER_MENU}            id=menuUser
${LOC_USER_MENU_LINK}       id=menuUserLink
${LOC_LOGGED_IN_NAME}       css=#menuUserLink .hi-user
${LOC_SIGN_OUT}             xpath=//div[@id='loginMiniTitle']//label[contains(.,'Sign out')]
${LOC_CART_ICON}            id=menuCart
${LOC_LOADER}               css=div.loader

# --- Login dialog ---
${LOC_LOGIN_USER}           name=username
${LOC_LOGIN_PASS}           name=password
${LOC_LOGIN_BUTTON}         xpath=//*[self::button or self::a][translate(normalize-space(.),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')='SIGN IN']
${LOC_CREATE_ACCOUNT}       css=a.create-new-account
${LOC_ERROR_MESSAGE}        id=signInResultMessage

# --- Registration form ---
${LOC_REG_USER}             name=usernameRegisterPage
${LOC_REG_EMAIL}            name=emailRegisterPage
${LOC_REG_PASS}             name=passwordRegisterPage
${LOC_REG_PASS_CONFIRM}     name=confirm_passwordRegisterPage
${LOC_REG_FIRST}            name=first_nameRegisterPage
${LOC_REG_LAST}             name=last_nameRegisterPage
${LOC_REG_PHONE}            name=phone_numberRegisterPage
${LOC_REG_COUNTRY}          name=countryListboxRegisterPage
${LOC_REG_CITY}             name=cityRegisterPage
${LOC_REG_ADDRESS}          name=addressRegisterPage
${LOC_REG_STATE}            xpath=//input[starts-with(@name,'state_')]
${LOC_REG_POSTAL}           name=postal_codeRegisterPage
${LOC_REG_AGREE}            name=i_agree
${LOC_REG_SUBMIT}           xpath=//*[self::button or self::a][normalize-space()='REGISTER']

# --- Catalog / product page ---
${LOC_PRODUCT_TITLE}        css=#Description h1
${LOC_ADD_TO_CART}          name=save_to_cart
${LOC_CART_REMOVE_LINKS}    xpath=//table//*[translate(normalize-space(text()),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')='REMOVE']
# Templates: CATEGORY / NAME are replaced inside the technical keywords
${TPL_CATEGORY_TILE}        id=CATEGORYImg
${TPL_PRODUCT_LINK}         xpath=//a[contains(@class,'productName')][contains(translate(normalize-space(.),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ'),'NAME')]

# --- Shopping cart ---
# NAME is replaced by the (upper-case) product name part; matching ignores letter case
${TPL_CART_PRODUCT_TEXT}    xpath=//table//*[contains(translate(normalize-space(.),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ'),'NAME')]
#${LOC_CART_REMOVE_LINKS}    xpath=//table//a[contains(translate(normalize-space(.),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ'),'REMOVE')]
${LOC_CHECKOUT_BUTTON}      id=checkOutButton
${TXT_SHOPPING_CART}        SHOPPING CART (
# --- Checkout / payment ---
${LOC_NEXT_BUTTON}          xpath=//*[@id='next_btn' or ((self::button or self::a) and translate(normalize-space(.),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')='NEXT')]
${LOC_SAFEPAY_RADIO}        css=input[name='safepay']
${LOC_SAFEPAY_USER}         name=safepay_username
${LOC_SAFEPAY_PASS}         name=safepay_password
${LOC_PAY_NOW_BUTTON}       xpath=//*[@id='pay_now_btn_SAFEPAY' or ((self::button or self::a) and contains(translate(normalize-space(.),'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ'),'PAY NOW'))]
${LOC_PROCEED_TO_PAYMENT}   id=next_btn
${TXT_ORDER_THANKS}         xpath=//*[contains(normalize-space(text()),'Thank you for buying with Advantage')]
