# Swag Labs automation testing with Robot Framework

Automated end-to-end test suite for [Swag Labs Demo Application](https://www.saucedemo.com/) built using **Robot Framework** with **Browser Library**.
This project verifies critical user flows such as login, checkout, sorting, and user restrictions.

---

## Tech stack

| Component | Description |
| ------------------- | --- |
| **Robot Framework** | Test automation framework using keyword-driven syntax |
| **Browser Library** | Web automation for Robot |
| **Python**          | Required for Robot Framework |
| **SauceDemo**       | Demo web app for testing ([https://www.saucedemo.com](https://www.saucedemo.com)) |

---

## Features covered

| Category                      | Description                                                                                 |
| ----------------------------- | ------------------------------------------------------------------------------------------- |
| ✅ **Login & User Roles**      | Validates login for multiple user types, including locked-out users                         |
| 🛒 **Add to Cart & Checkout** | Tests product selection, checkout flow, and purchase confirmation                           |
| 📦 **Price Verification**     | Validates total cost and displayed cart price accuracy                                      |
| 🔠 **Sorting Functionality**  | Ensures sorting by price (low-high, high-low) and alphabetically (A-Z, Z-A) works correctly |
| 🔒 **User Restriction**       | Confirms locked-out and problem users behave as expected                                    |

---

## Files

### **swaglab.robot**

Contains test scenarios:

* Successful purchases for multiple working user accounts
* Login restriction for locked-out users
* Edge cases like uneditable last name for problem users
* Sorting verification (price and alphabet)

### **common.resource**

Reusable keywords and variables:

* `Open Swag lab website`
* `Login Swag lab`
* `Add products to cart`
* `Checkout`
* `Sort product by options`
* `Get all product names/prices`
* `Logout Swag lab`
* `End Test`

---

## Setup & Installation

### **1. Clone the repository**

```bash
git clone https://github.com/musictwo2117/swaglab-automation.git
cd swaglab-automation
```

### **2. Create a virtual environment**

```bash
python -m venv venv
source venv/bin/activate      # macOS/Linux
venv\Scripts\activate         # Windows
```

### **3. Install dependencies**

```bash
pip install -U pip
pip install robotframework
pip install robotframework-browser
```

### **4. Initialize the Browser library**

```bash
rfbrowser init
```

---

## Running the tests

To run all tests:

```bash
robot swaglab.robot
```

To run a specific test case:

```bash
robot -t "Check sorting by price low to high" swaglab.robot
```

To generate a detailed log and report:

```bash
robot -d results swaglab.robot
```

Reports will be available under:

```
results/log.html
results/report.html
```

---

## Configuration

| Variable      | Description             | Default        |
| ------------- | ----------------------- | -------------- |
| `${BROWSER}`  | Browser to run tests in | `chromium`     |
| `${HEADLESS}` | Run in headless mode    | `false`        |

---

## Sample Output

After running:

```
robot swaglab.robot
```

You’ll get:

* **report.html** – Summary of all tests
* **log.html** – Step-by-step execution details
* **output.xml** – Machine-readable report
