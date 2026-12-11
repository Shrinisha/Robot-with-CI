# Advantage Online Shopping - Robot Framework test automation

## Setup
```
python -m venv .venv && source .venv/bin/activate     # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```
Chrome or Firefox must be installed (Selenium Manager downloads the driver automatically).

## Run
```
./run_tests.sh                                   # everything + regenerates keyword docs
robot --outputdir results tests                  # all tests
robot -d results tests/Test1_singleproduct.robot
robot -d results --variable HEADLESS:True --variable BROWSER:chrome tests
robot -d results --variable PRODUCT_SET:P_TRIPLE tests/Test2_MultipleProduct.robot
```
Reports: `results/report.html`, `results/log.html`. Keyword docs: `docs/index.html`.

## Structure (3 layers)
| Layer | Path | Audience |
|---|---|---|
| Test cases (business language only) | `tests/` | testers / business |
| Business keywords | `resources/business/` | testers / business |
| Technical keywords (Selenium, waits, CSV) | `resources/technical/`, `libraries/TestData.py` | automation engineers |
| Locators | `resources/locators.resource` | automation engineers |
| Configuration | `config/settings.resource` | everyone |
| Test data | `data/*.csv` (`register.csv`, `products.csv`, `Invalid_Login.csv`) | testers / business |

## Creating a new test from the business perspective
Only use keywords from `docs/index.html` -> "Business keywords". Add data by adding rows to the CSV files
(e.g. a new product set `P_FIVE` in `products.csv`) and pass its ID to the keyword.

## Existing customer for Scenario 2
Scenario 2 logs in with the fixed customer from `data/existing_users.csv` and registers nobody.
.

## Repeatability
* Scenario 1 and the negative-login test register customers with a generated unique user name (`rf<timestamp><letters>`), so no test depends on earlier runs.
* Every test starts and closes its own browser session; tests do not depend on each other.

## Verifications (business view)
* Scenario runs through without errors (each step waits for and checks the expected page state).
* Login fails with wrong credentials: `tests/negativelogin.robot` (checks the error message and that nobody is logged in).
* Cart holds exactly the selected products `Shopping Cart Contains Exactly The Selected Products` and Cart Quantity should be right.
