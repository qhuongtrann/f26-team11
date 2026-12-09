# UML Class Diagram (final)

GitHub renders the diagrams below. To export an image for the SRS, paste the code at https://mermaid.live.

## Domain model

```mermaid
classDiagram
    class Customer {
        -Long customerId
        -String name
        -String email
        -String password
        -String address
    }
    class Provider {
        -Long providerId
        -String name
        -String email
        -String password
        -Integer age
        -Double rating
    }
    class ErrandTask {
        -Long taskId
        -String title
        -String description
        -String category
        -String location
        -Double fee
        -String status
        -String proofNotes
    }
    class Review {
        -Long reviewId
        -Integer stars
        -String comment
    }

    Customer "1" --> "0..*" ErrandTask : places
    Provider "0..1" <-- "0..*" ErrandTask : claims
    Review "0..1" --> "1" ErrandTask : reviews
    Review "0..*" --> "1" Customer : written by
    Review "0..*" --> "1" Provider : about
```

## Application layers (Customer actor)

```mermaid
classDiagram
    class CustomerPageController {
        +showForm()
        +register()
    }
    class OrderPageController {
        +showForm()
        +placeOrder()
        +myOrders()
        +showEditForm()
        +updateOrder()
        +cancelOrder()
    }
    class ReviewController {
        +showReviewForm()
        +createReview()
        +runnerReviews()
    }
    class CustomerService {
        +register()
        +findAll()
        +findById()
    }
    class ErrandTaskService {
        +placeOrder()
        +findByCustomer()
        +updateOrder()
        +cancelOrder()
        +problemWithChanging()
        +claimTask()
    }
    class ReviewService {
        +create()
        +problemWith()
    }
    class PasswordHasher {
        +hash()
        +matches()
    }
    class CustomerRepository
    class ErrandTaskRepository
    class ReviewRepository
    class ProviderRepository
    class InvalidRequestException
    class UiExceptionHandler

    CustomerPageController --> CustomerService
    OrderPageController --> ErrandTaskService
    OrderPageController --> CustomerService
    OrderPageController --> ReviewRepository
    ReviewController --> ReviewService
    ReviewController --> ErrandTaskService
    CustomerService --> CustomerRepository
    CustomerService --> PasswordHasher
    ErrandTaskService --> ErrandTaskRepository
    ErrandTaskService --> CustomerRepository
    ErrandTaskService --> ProviderRepository
    ReviewService --> ReviewRepository
    ReviewService --> ErrandTaskRepository
    ReviewService --> ProviderRepository
    UiExceptionHandler ..> InvalidRequestException : handles
```

*Runner-side controllers and REST controllers (`CustomerController`, `ProviderController`, `ErrandTaskController`) follow the same controller, service, repository pattern. Teammates: add any classes you created.*
