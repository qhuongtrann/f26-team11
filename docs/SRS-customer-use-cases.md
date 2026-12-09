# SRS: Customer Use Cases (final implementation)

This section replaces the Customer use cases in the team SRS. All four are implemented, with pages, backend logic and storage in Neon.

**Actor: Customer.** A person who needs an errand or chore done and posts it for runners.
**Assumption:** There is no login. A customer picks their profile from a dropdown on the order pages (see Known Limitations in `backend-api/README.md`).

## UC-1 Create a profile (US-1)
| | |
|---|---|
| **Story** | As a customer, I want to create a user profile so that I can place orders. |
| **Precondition** | The customer is new and has no profile. |
| **Main flow** | 1. Customer opens the application and chooses **Create a Profile**. 2. Customer enters name, email, password and optionally an address. 3. System validates the input. 4. System saves the profile with a hashed password. 5. System sends the customer to the order form with a welcome message. |
| **Alternate flows** | A. Missing name or email, invalid email format, password shorter than 8 characters, or an email already in use: the system shows a message and keeps the entered values. |
| **Postcondition** | A `customers` row exists in the database and persists after a refresh. |

## UC-2 Leave a review (US-2)
| | |
|---|---|
| **Story** | As a customer, I want to leave a review so that runners can receive feedback. |
| **Precondition** | The customer has an order with status `Completed` and a runner assigned that has not been reviewed. |
| **Main flow** | 1. Customer opens My Orders and sees a prompt that completed orders await a review. 2. Customer chooses **Leave a review**. 3. Customer selects 1 to 5 stars and optionally writes a comment. 4. System saves the review and updates the runner's average rating. 5. System returns to My Orders showing the stars. |
| **Alternate flows** | A. No rating chosen: the system asks for 1 to 5 stars. B. Order not completed, already reviewed, or unknown ID: the system shows a clear message. C. Comment over 255 characters: the system shows a message. |
| **Postcondition** | One `reviews` row linked to the order, customer and runner. The runner's `rating` is the average of their reviews. |

## UC-3 Place an order (US-3)
| | |
|---|---|
| **Story** | As a customer, I want to place an order, so it can be fulfilled. |
| **Precondition** | The customer has a profile. |
| **Main flow** | 1. Customer opens the application and chooses **Post an Errand**. 2. Customer selects their profile and enters title, description, optional category, location and fee. 3. System validates the input. 4. System saves the order with status `Open`. 5. System shows My Orders with a confirmation. |
| **Alternate flows** | A. Missing required fields, fee not a positive number, or text over 255 characters: the system shows a message and keeps the entered values. |
| **Postcondition** | A `tasks` row with status `Open` linked to the customer, available for runners to claim. |

## UC-4 Change or cancel an order (US-4)
| | |
|---|---|
| **Story** | As a customer, I want to cancel an order so that I can change it or in case I've changed my mind. |
| **Precondition** | The customer has an order with status `Open` (not yet claimed by a runner). |
| **Main flow (change)** | 1. On My Orders the customer chooses **Edit**. 2. Customer changes the details and saves. 3. System validates and saves, then confirms. |
| **Main flow (cancel)** | 1. On My Orders the customer chooses **Cancel order**. 2. System asks for confirmation. 3. System sets the status to `Cancelled` and confirms. |
| **Alternate flows** | A. Order already claimed, in progress, completed or cancelled: no Edit or Cancel is offered, and direct links show a message instead. B. Invalid edits: the system shows a message and keeps the entered values. |
| **Postcondition** | The `tasks` row is updated or has status `Cancelled`. Runners cannot claim a cancelled order. |

## Non-functional requirements
* **Security & privacy:** passwords are salted and hashed (PBKDF2) and never returned by the API. User text is HTML-escaped on every page. Error pages show plain messages with no stack traces.
* **Usability:** every form validates with a clear message and keeps entered values. A confirmation step guards cancellation. Success messages confirm saved changes.
* **Persistence:** all data is stored in Neon Postgres through JPA and survives page refreshes and restarts.
