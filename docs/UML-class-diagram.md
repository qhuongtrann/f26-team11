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
    class ProviderMvcController {
        +registerPage()
        +registerProvider()
        +dashboard()
        +runnerProfile()
        +taskDetails()
        +claimTask()
        +claimedTasks()
        +completeTask()
        +cancelTask()
        +loginPage()
        +login()
        +logout()
    }
    class CustomerController
    class ProviderController
    class ErrandTaskController

    class CustomerService {
        +register()
        +findAll()
        +findById()
    }
    class ProviderService {
        +create()
        +findById()
        +findByEmail()
    }
    class ErrandTaskService {
        +placeOrder()
        +findByCustomer()
        +updateOrder()
        +cancelOrder()
        +problemWithChanging()
        +claimTask()
        +search()
        +findById()
        +findTasksByProvider()
        +update()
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
    class ProviderRepository
    class ErrandTaskRepository
    class ReviewRepository
    class InvalidRequestException
    class UiExceptionHandler

    Customer "1" --> "0..*" ErrandTask : places
    Provider "0..1" <-- "0..*" ErrandTask : claims
    Review "0..1" --> "1" ErrandTask : reviews
    Review "0..*" --> "1" Customer : written by
    Review "0..*" --> "1" Provider : about

    CustomerPageController --> CustomerService
    OrderPageController --> ErrandTaskService
    OrderPageController --> CustomerService
    OrderPageController --> ReviewRepository
    ReviewController --> ReviewService
    ReviewController --> ErrandTaskService
    ReviewController --> ProviderService
    ReviewController --> ReviewRepository

    ProviderMvcController --> ProviderService
    ProviderMvcController --> ErrandTaskService
    ProviderMvcController --> ReviewRepository
    ProviderMvcController --> PasswordHasher

    CustomerService --> CustomerRepository
    CustomerService --> PasswordHasher
    ProviderService --> ProviderRepository
    ProviderService --> PasswordHasher
    ErrandTaskService --> ErrandTaskRepository
    ErrandTaskService --> CustomerRepository
    ErrandTaskService --> ProviderRepository
    ReviewService --> ReviewRepository
    ReviewService --> ErrandTaskRepository
    ReviewService --> ProviderRepository

    UiExceptionHandler ..> InvalidRequestException : handles