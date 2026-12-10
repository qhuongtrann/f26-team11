# SRS: Runner / Provider Use Cases (final implementation)

This section documents the Runner (Provider) use cases implemented for the final release, with pages, backend logic, session handling, and storage in Neon.

**Actor: Provider (Runner).** A user who registers/logs in to browse open errands, claim tasks, complete drop-offs with proof notes, and view their profile, average rating, and customer reviews.
**Assumption:** Runner authentication uses salted PBKDF2 password hashing (`PasswordHasher`) and stores `providerId` in the HTTP session until `/logout` invalidates the session.

## UC-5 Register and log in as a runner (US-5)
| | |
|---|---|
| **Story** | As a runner, I want to register and log in so that I can claim errands and keep my session active until I log out. |
| **Precondition** | The application and Neon database are running. |
| **Main flow** | 1. Runner opens `/provider/register` (name, email, password, age) or `/provider/login` (email, password). 2. On registration, password is hashed via `PasswordHasher.hash(...)` and `rating` defaults to `0.0`. On login, credentials are verified against the stored hash. 3. System stores `providerId` in `HttpSession` and redirects to `/provider/dashboard`. |
| **Alternate flows** | A. Invalid password or account not found on login: system shows an error message on `/provider/login`. B. Visiting `/provider/login` or `/provider/register` while already logged in: system redirects to `/provider/dashboard`. C. Clicking **Log Out** (`/logout`): system invalidates the session and redirects to `/`. |
| **Postcondition** | A `providers` row exists in Neon; `providerId` remains in the session until `/logout` or server restart. |

## UC-6 Browse and claim an open errand (US-6)
| | |
|---|---|
| **Story** | As a runner, I want to browse open errands and claim one so that I can fulfill it. |
| **Precondition** | A runner is logged in and at least one task has status `OPEN`. |
| **Main flow** | 1. Runner opens `/provider/dashboard` and views open errands. 2. Runner clicks **View Details** (`/provider/task/{id}`) and submits **Claim Task** (`POST /provider/task/{id}/claim`). 3. System assigns the runner to the task, updates status to `CLAIMED`, and redirects to `/provider/claimed`. |
| **Alternate flows** | A. Unauthenticated user attempts to claim or view `/provider/claimed`: system redirects to `/provider/register`. |
| **Postcondition** | The `tasks` row in Neon has `status = 'CLAIMED'` and `provider_id` set to the runner's ID, and appears under `/provider/claimed`. |

## UC-7 Complete a claimed errand with proof notes or release it (US-7)
| | |
|---|---|
| **Story** | As a runner, I want to submit proof notes when completing an errand (or cancel/release it) so task progress is accurately tracked. |
| **Precondition** | A runner is logged in and has a `CLAIMED` task on `/provider/claimed`. |
| **Main flow (complete)** | 1. On `/provider/claimed`, runner enters drop-off proof notes (`proofNotes`) and submits completion (`POST /provider/task/{id}/complete`). 2. System validates `proofNotes` is non-empty and updates task status to `COMPLETED`. 3. System redirects back to `/provider/claimed`. |
| **Main flow (cancel / release)** | 1. Runner submits cancel (`POST /provider/task/{id}/cancel`). 2. System clears `provider` (`null`) and sets status back to `OPEN`, redirecting to `/provider/dashboard`. |
| **Alternate flows** | A. Missing or whitespace-only `proofNotes` on completion: system does not mark the task `COMPLETED` and redirects to `/provider/claimed`. |
| **Postcondition** | Completed tasks have `status = 'COMPLETED'` in Neon; cancelled tasks return to `status = 'OPEN'` with no assigned runner. |

## UC-8 View runner profile and customer reviews (US-8)
| | |
|---|---|
| **Story** | As a runner, I want to view my profile, average star rating, and customer reviews so I can see feedback on my completed errands. |
| **Precondition** | Runner account exists in the database (and is logged in for `/provider/profile`). |
| **Main flow** | 1. Runner opens `/provider/profile` (or `/reviews/provider/{providerId}`). 2. System retrieves provider details, reviews ordered by most recent, and average star rating. 3. System renders the runner profile and review list. |
| **Alternate flows** | A. Unauthenticated user visits `/provider/profile` without a `providerId` parameter: system redirects to `/provider/login`. |
| **Postcondition** | Runner profile info, review count, average rating, and customer ratings/comments are displayed from Neon. |