# ErrandRunner Testing Plan

**Team:** f26-team11  **Project:** ErrandRunner, a neighborhood task and errand marketplace
**Approach:** FreeMarker (server-side rendering) with a Spring Boot REST API and a Neon Postgres database

## Actors and use cases covered

| Actor | Use case | Page(s) |
|---|---|---|
| Customer | US-1 Create a profile | `/customers/new` |
| Customer | US-3 Place an order | `/orders/new` |
| Customer | US-2 Leave a review | `/orders`, `/reviews/new?taskId=ID` |
| Customer | US-4 Change or cancel an order | `/orders`, `/orders/ID/edit` |
| Runner | *(teammate: add runner use cases and scenarios here)* | |

## Common setup

1. Start the app (see `backend-api/README.md`). Wait for `Started ErrandRunnerApplication`.
2. Open `http://localhost:8080/`.
3. Keep the Neon SQL Editor open to verify stored data.
4. Replace `ID` in URLs with real IDs from Neon (`SELECT customer_id, name FROM customers;`).

---

## Functional Scenarios

### Scenario F1: US-1 Create a profile
* **Setup:** App running. No customer with the email `new.customer@example.com` exists.
* **Steps:**
  1. On the home page, click **Create a Profile**.
  2. Click **Create profile** with the fields empty. Then try a password of `abc`, then an email of `notanemail`.
  3. Enter a name, `new.customer@example.com`, an 8+ character password and an address, then submit.
  4. In Neon run `SELECT customer_id, name, email FROM customers;`.
  5. Go back to `/customers/new` and sign up again with the same email.
* **Expected Outcome:**
  * Steps 2 show a clear red message each time, and the form keeps what was typed (except the password).
  * Step 3 lands on `/orders/new` with a green welcome message and the new customer preselected.
  * Step 4 shows the new row. It is still there after refreshing the app.
  * Step 5 shows "An account with that email already exists."

### Scenario F2: US-3 Place an order
* **Setup:** At least one customer profile exists.
* **Steps:**
  1. Open `/orders/new`.
  2. Submit with the title empty, then with fee `0`, then with a description longer than 255 characters.
  3. Choose a customer and enter a valid title, description, location and fee, then submit.
  4. Refresh the My Orders page. In Neon run `SELECT task_id, title, status, customer_id FROM tasks;`.
* **Expected Outcome:**
  * Step 2 shows a clear message each time and keeps the entered values.
  * Step 3 redirects to `/orders?customerId=ID` with "Your order was placed" and the order shown with status `Open`.
  * Step 4 shows the order still listed and one new `Open` row in Neon.

### Scenario F3: US-2 Customer reviews
* **Setup:** A completed order with a runner exists. Simulate the runner finishing it in Neon:
  `UPDATE tasks SET status='Completed', provider_id=<runner id> WHERE task_id=<task id>;`
* **Steps:**
  1. Open `/orders?customerId=ID`.
  2. Click **Leave a review**. Submit without choosing stars.
  3. Choose 4 stars, add a comment and submit.
  4. Refresh. Click the review link for the same order again.
  5. Open `/reviews/provider/PROVIDER_ID`.
* **Expected Outcome:**
  * Step 1 shows a yellow "How did it go?" banner and a **Leave a review** button.
  * Step 2 shows "Please choose a rating from 1 to 5 stars."
  * Step 3 returns to My Orders with "Thanks! Your review was saved" and the stars shown on the order. The comment is optional.
  * Step 4 shows the stars persisted and the second attempt says "You have already reviewed this order."
  * Step 5 shows the runner's average rating and the review.

### Scenario F4: US-4 Change or cancel an order
* **Setup:** Two `Open` orders exist for a customer, called A and B.
* **Steps:**
  1. On My Orders click **Edit** on order A, change the fee and save.
  2. Click **Edit** on order A, clear the title, and save.
  3. Click **Cancel order** on order B. Dismiss the confirmation once, then accept it.
  4. Refresh My Orders and check Neon: `SELECT task_id, status FROM tasks;`.
* **Expected Outcome:**
  * Step 1 shows "Your order was updated" and the new fee persists after refresh.
  * Step 2 shows "Please enter a task title." with the other fields kept.
  * Step 3 does nothing when dismissed. When accepted it shows "Your order ... was cancelled", the status reads `Cancelled`, and no Edit or Cancel buttons remain for B.
  * Step 4 shows B with status `Cancelled` in Neon.

---

## Security & Privacy Requirements

### Scenario S1: Passwords are never stored or returned in plain text
* **Setup:** Create a profile with password `MySecret123` (Scenario F1).
* **Steps:**
  1. In Neon run `SELECT email, password FROM customers ORDER BY customer_id DESC LIMIT 1;`.
  2. Open `http://localhost:8080/api/customers` in the browser.
* **Expected Outcome:** The stored password starts with `pbkdf2$` and does not contain `MySecret123`. The JSON from the API contains no `password` field.

### Scenario S2: User-entered text cannot inject HTML or scripts
* **Setup:** A customer profile exists.
* **Steps:**
  1. Place an order with the title `<script>alert('x')</script>` and the description `<b>bold</b>`.
  2. Open My Orders and the order's Edit page.
* **Expected Outcome:** The title and description appear as literal text. No alert pops up and no bold formatting is applied.

### Scenario S3: Orders a runner has claimed are protected from changes
* **Setup:** An order with status `Claimed` (for example: `UPDATE tasks SET status='Claimed', provider_id=<id> WHERE task_id=<id>;`).
* **Steps:**
  1. Open My Orders. Look at the Actions column for that order.
  2. Type `/orders/ID/edit` for that order directly into the address bar.
* **Expected Outcome:** No Edit or Cancel buttons are shown. The Edit page shows a message that the order can no longer be changed or cancelled, and no form.

### Scenario S4: Errors do not reveal internals
* **Setup:** None.
* **Steps:** Open `/reviews/new?taskId=9999`, `/orders?customerId=9999` and `/orders/abc/edit`.
* **Expected Outcome:** Each shows a short plain message (not found, or invalid link). No stack trace, SQL or class names appear.

---

## Usability Requirements

### Scenario U1: Mistakes are explained and no work is lost
* **Setup:** A customer profile exists.
* **Steps:** On `/orders/new`, fill in every field except a valid fee (type `-5`), and submit.
* **Expected Outcome:** A red message says the fee must be greater than 0. Every other field still holds what was typed.

### Scenario U2: The next step is always offered
* **Setup:** A customer with a completed, unreviewed order.
* **Steps:**
  1. Open `/orders?customerId=ID`.
  2. Open `/` and follow the **Create a Profile** and **Post an Errand** buttons.
* **Expected Outcome:** The review prompt appears at the top of My Orders without searching for it. The home page buttons lead to the profile and order forms. Success messages confirm each saved action.

### Scenario U3: Destructive actions ask first
* **Setup:** An `Open` order.
* **Steps:** Click **Cancel order**.
* **Expected Outcome:** A confirmation box appears. Choosing Cancel in that box leaves the order unchanged.
