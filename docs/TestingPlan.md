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
| Runner | US-5 Register & log in | `/provider/register`, `/provider/login`, `/logout` |
| Runner | US-6 Browse & claim open errands | `/provider/dashboard`, `/provider/task/ID`, `/provider/claimed` |
| Runner | US-7 Complete with proof notes or release | `/provider/claimed` |
| Runner | US-8 View profile & customer reviews | `/provider/profile`, `/reviews/provider/PROVIDER_ID` |

## Common setup

1. Start the app (see `backend-api/README.md`). Wait for `Started ErrandRunnerApplication`.
2. Open `http://localhost:8080/` (or `https://errandrunner-api.onrender.com/` for the deployed instance).
3. Keep the Neon SQL Editor open to verify stored data.
4. Replace `ID` and `PROVIDER_ID` in URLs with real IDs from Neon (`SELECT customer_id, name FROM customers;` and `SELECT provider_id, name FROM providers;`).

---

## Functional Scenarios

### Scenario F1: US-1 Create a profile
- **Setup:** App running. No customer with the email `new.customer@example.com` exists.
- **Steps:**
  1. On the home page, click **Create a Profile**.
  2. Click **Create profile** with the fields empty. Then try a password of `abc`, then an email of `notanemail`.
  3. Enter a name, `new.customer@example.com`, an 8+ character password and an address, then submit.
  4. In Neon run `SELECT customer_id, name, email FROM customers;`.
  5. Go back to `/customers/new` and sign up again with the same email.
- **Expected Outcome:**
  - Steps 2 show a clear red message each time, and the form keeps what was typed (except the password).
  - Step 3 lands on `/orders/new` with a green welcome message and the new customer preselected.
  - Step 4 shows the new row. It is still there after refreshing the app.
  - Step 5 shows "An account with that email already exists."

### Scenario F2: US-3 Place an order
- **Setup:** At least one customer profile exists.
- **Steps:**
  1. Open `/orders/new`.
  2. Submit with the title empty, then with fee `0`, then with a description longer than 255 characters.
  3. Choose a customer and enter a valid title, description, location and fee, then submit.
  4. Refresh the My Orders page. In Neon run `SELECT task_id, title, status, customer_id FROM tasks;`.
- **Expected Outcome:**
  - Step 2 shows a clear message each time and keeps the entered values.
  - Step 3 redirects to `/orders?customerId=ID` with "Your order was placed" and the order shown with status `Open`.
  - Step 4 shows the order still listed and one new `Open` row in Neon.

### Scenario F3: US-2 Customer reviews
- **Setup:** A completed order with a runner exists. Simulate the runner finishing it in Neon (or complete it via Scenario F7):
  `UPDATE tasks SET status='Completed', provider_id=<runner id> WHERE task_id=<task id>;`
- **Steps:**
  1. Open `/orders?customerId=ID`.
  2. Click **Leave a review**. Submit without choosing stars.
  3. Choose 4 stars, add a comment and submit.
  4. Refresh. Click the review link for the same order again.
  5. Open `/reviews/provider/PROVIDER_ID`.
- **Expected Outcome:**
  - Step 1 shows a yellow "How did it go?" banner and a **Leave a review** button.
  - Step 2 shows "Please choose a rating from 1 to 5 stars."
  - Step 3 returns to My Orders with "Thanks! Your review was saved" and the stars shown on the order. The comment is optional.
  - Step 4 shows the stars persisted and the second attempt says "You have already reviewed this order."
  - Step 5 shows the runner's average rating and the review.

### Scenario F4: US-4 Change or cancel an order
- **Setup:** Two `Open` orders exist for a customer, called A and B.
- **Steps:**
  1. On My Orders click **Edit** on order A, change the fee and save.
  2. Click **Edit** on order A, clear the title, and save.
  3. Click **Cancel order** on order B. Dismiss the confirmation once, then accept it.
  4. Refresh My Orders and check Neon: `SELECT task_id, status FROM tasks;`.
- **Expected Outcome:**
  - Step 1 shows "Your order was updated" and the new fee persists after refresh.
  - Step 2 shows "Please enter a task title." with the other fields kept.
  - Step 3 does nothing when dismissed. When accepted it shows "Your order ... was cancelled", the status reads `Cancelled`, and no Edit or Cancel buttons remain for B.
  - Step 4 shows B with status `Cancelled` in Neon.

### Scenario F5: US-5 Runner registration, login, session persistence, and logout
- **Setup:** App running with Neon connected. No runner with `runner.test@example.com` exists.
- **Steps:**
  1. Open `/provider/register`, fill in name, `runner.test@example.com`, password `RunnerPass123`, and age, then submit.
  2. Click **Log Out** (`/logout`), then log back in at `/provider/login` with `runner.test@example.com` and `RunnerPass123`.
  3. Navigate to `/provider/login` while still logged in.
  4. In Neon run `SELECT provider_id, name, email, rating FROM providers WHERE email = 'runner.test@example.com';`.
- **Expected Outcome:**
  - Step 1 creates the runner with `rating = 0.0` and redirects to `/provider/dashboard` with **Profile & Reviews** and **Log Out** visible.
  - Step 2 logs in successfully and lands on `/provider/dashboard`.
  - Step 3 redirects automatically to `/provider/dashboard` because the session is still active.
  - Step 4 confirms the runner row is persisted in Neon.

### Scenario F6: US-6 Browse and claim an open errand
- **Setup:** A runner is logged in and at least one `OPEN` task exists.
- **Steps:**
  1. Open `/provider/dashboard` and click **View Details** on an `OPEN` task.
  2. Click **Claim Task** (`POST /provider/task/{id}/claim`).
  3. Check `/provider/claimed` and run `SELECT task_id, status, provider_id FROM tasks WHERE task_id = <id>;` in Neon.
- **Expected Outcome:**
  - Step 2 redirects to `/provider/claimed`.
  - Step 3 shows the task listed under **My Claimed Tasks** with `status = 'CLAIMED'` and `provider_id` matching the runner in Neon.

### Scenario F7: US-7 Complete claimed errand with proof notes or cancel back to open
- **Setup:** A runner has a `CLAIMED` task on `/provider/claimed`.
- **Steps:**
  1. On `/provider/claimed`, leave proof notes blank/whitespace and click complete.
  2. Enter valid proof notes (e.g., `"Left groceries on front porch"`) and submit complete.
  3. On a second claimed task, click cancel (`POST /provider/task/{id}/cancel`).
  4. Verify task statuses in Neon (`SELECT task_id, status, provider_id FROM tasks;`).
- **Expected Outcome:**
  - Step 1 does not mark the task `COMPLETED`.
  - Step 2 updates the first task to `COMPLETED` on `/provider/claimed` and in Neon.
  - Step 3 returns the second task to `OPEN` with `provider_id = NULL` and redirects to `/provider/dashboard`.

### Scenario F8: US-8 View runner profile and reviews
- **Setup:** A runner has completed a task and received a customer review.
- **Steps:**
  1. Click **Profile & Reviews** (`/provider/profile`) and also visit `/reviews/provider/PROVIDER_ID`.
- **Expected Outcome:**
  - Both pages load without error and display the runner's details, updated average star rating, and submitted customer review(s).

---

## Performance & Cross-Cutting Requirements

### Scenario P1: Browse & dashboard response time < 2 seconds
- **Setup:** Server under typical load connected to Neon Postgres with active providers and 10+ tasks.
- **Steps:**
  1. Measure response time for loading `/provider/dashboard` and `/orders`.
  2. Repeat 10 times.
- **Expected Outcome:** At least 95% of requests complete in ≤ 2.0 seconds.

### Scenario P2: Runner profile & reviews page load < 1.5 seconds
- **Setup:** Server under typical load with a provider profile containing multiple completed tasks and reviews.
- **Steps:**
  1. Measure response time for loading `/provider/profile` and `/reviews/provider/PROVIDER_ID`.
  2. Repeat 10 times.
- **Expected Outcome:** At least 95% of requests complete in ≤ 1.5 seconds.

---

## Security & Privacy Requirements

### Scenario S1: Passwords are never stored or returned in plain text
- **Setup:** Create a customer profile with password `MySecret123` (Scenario F1) and a runner profile with password `RunnerPass123` (Scenario F5).
- **Steps:**
  1. In Neon run `SELECT email, password FROM customers ORDER BY customer_id DESC LIMIT 1;` and `SELECT email, password FROM providers ORDER BY provider_id DESC LIMIT 1;`.
  2. Open `http://localhost:8080/api/customers` in the browser.
- **Expected Outcome:** Stored passwords start with `pbkdf2$` and do not contain plain text passwords. The JSON from the API contains no `password` field.

### Scenario S2: User-entered text cannot inject HTML or scripts
- **Setup:** A customer profile exists.
- **Steps:**
  1. Place an order with the title `<script>alert('x')</script>` and the description `<b>bold</b>`.
  2. Open My Orders and the order's Edit page.
- **Expected Outcome:** The title and description appear as literal text. No alert pops up and no bold formatting is applied.

### Scenario S3: Orders a runner has claimed are protected from changes
- **Setup:** An order with status `Claimed` (for example: `UPDATE tasks SET status='Claimed', provider_id=<id> WHERE task_id=<id>;`).
- **Steps:**
  1. Open My Orders. Look at the Actions column for that order.
  2. Type `/orders/ID/edit` for that order directly into the address bar.
- **Expected Outcome:** No Edit or Cancel buttons are shown. The Edit page shows a message that the order can no longer be changed or cancelled, and no form.

### Scenario S4: Errors do not reveal internals and unauthenticated runner routes redirect
- **Setup:** Logged-out session.
- **Steps:**
  1. Open `/reviews/new?taskId=9999`, `/orders?customerId=9999`, and `/orders/abc/edit`.
  2. Attempt to access `/provider/profile` or `/provider/claimed` while logged out.
- **Expected Outcome:** Invalid IDs/links show short plain messages with no stack trace, SQL, or class names. Unauthenticated runner routes redirect cleanly to login/registration without exposing session data.

---

## Usability Requirements

### Scenario U1: Mistakes are explained and no work is lost
- **Setup:** A customer profile exists.
- **Steps:** On `/orders/new`, fill in every field except a valid fee (type `-5`), and submit.
- **Expected Outcome:** A red message says the fee must be greater than 0. Every other field still holds what was typed.

### Scenario U2: The next step is always offered
- **Setup:** A customer with a completed, unreviewed order.
- **Steps:**
  1. Open `/orders?customerId=ID`.
  2. Open `/` and follow the **Create a Profile** and **Post an Errand** buttons.
- **Expected Outcome:** The review prompt appears at the top of My Orders without searching for it. The home page buttons lead to the profile and order forms. Success messages confirm each saved action.

### Scenario U3: Destructive actions ask first
- **Setup:** An `Open` order.
- **Steps:** Click **Cancel order**.
- **Expected Outcome:** A confirmation box appears. Choosing Cancel in that box leaves the order unchanged.