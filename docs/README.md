## Title
> ErrandRunner

## Team Members
> Joyce Tran
 

> Jessie Bernardino-Dominguez  

 

## Description 
> ErrandRunner is a platform designed for small daily chores/tasks that elders or people with restricted mobility, might need assistance in fulfilling said tasks. The system allows for the customers to request items to be delivered to their doorstep, which in turn also provides others with job opportunities.
>

## App Functions
1. Customer (the user with the customer role):
    1. Create/modify customer profile - Register as a customer and request items to be fulfilled by the provider.
    2. View available services - Browse through different stores and items in said stores.
    3. Subscribe to available services - Subscribe for a weekly, bi-weekly, or monthly fulfillment of items if its a reoccuring necessity, such as, groceries.
    4. Write reviews for provided services - Leave Feedback on the speed, efficiency, providers, and overall efficiency of the system.
    
2. Provider (the user with the provider role):
    1. Register, log in, and manage runner profile - Register or log in with salted PBKDF2 password hashing, maintain session persistence until logout, and view runner profile details and ratings.
    2. Browse and claim open errands - View open tasks, inspect task details, and claim errands to fulfill.
    3. Complete or release claimed errands - Finalize claimed tasks with required drop-off proof notes (`COMPLETED`) or release a claimed task back to `OPEN`.
    4. View ratings and customer reviews - View overall average star rating and customer reviews on the runner profile and reviews page.