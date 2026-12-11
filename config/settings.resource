*** Settings ***
Documentation     Central configuration. Every value can be overridden on the command line,
...               e.g.  robot --variable BROWSER:firefox --variable HEADLESS:True tests

*** Variables ***
${LOGIN_URL}      http://www.advantageonlineshopping.com/
${BROWSER}        chrome
${HEADLESS}       False
${TIMEOUT}        20s