<#ftl output_format="HTML">
<!DOCTYPE html>
<html lang="en">

<head>
    <title>Place an Order - ErrandRunner</title>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="/css/vendor.css">
    <link rel="stylesheet" href="/style.css">
</head>

<body class="bg-light">

<header class="bg-white">
    <div class="container-fluid">
        <div class="row py-3 border-bottom align-items-center">

            <div class="col-sm-4 col-lg-3 text-center text-sm-start">
                <a href="/" class="text-decoration-none">
                    <h2 class="text-primary fw-bold mb-0">
                        ErrandRunner
                    </h2>
                </a>
            </div>

            <div class="col-sm-8 col-lg-9">
                <ul class="navbar-nav list-unstyled d-flex flex-row gap-3 gap-lg-4 justify-content-center justify-content-lg-end flex-wrap align-items-center mb-0 fw-bold text-uppercase">

                    <li class="nav-item">
                        <a href="/" class="nav-link">Home</a>
                    </li>

                    <li class="nav-item">
                        <a href="/customer/request" class="nav-link">Post Task</a>
                    </li>

                    <li class="nav-item active">
                        <a href="/orders/new" class="nav-link text-primary">Place Order</a>
                    </li>

                    <li class="nav-item">
                        <a href="/orders" class="nav-link">My Orders</a>
                    </li>

                </ul>
            </div>

        </div>
    </div>
</header>

<section class="py-5 bg-light">
    <div class="container" style="max-width: 720px;">
        <div class="bg-white p-4 p-md-5 border border-dark-subtle">

            <h2 class="section-title fw-bold mb-2">
                Place an Order
            </h2>
            <p class="text-muted mb-4">
                Tell us what you need done and a runner can claim it.
            </p>

            <#if success??>
                <div class="alert alert-success">
                    ${success}
                </div>
            </#if>

            <#if error??>
                <div class="alert alert-danger">
                    ${error}
                </div>
            </#if>

            <form action="/orders" method="post">

                <div class="mb-3">
                    <label for="customerId" class="form-label fw-bold">
                        Customer's Name
                    </label>
                    <select id="customerId"
                            name="customerId"
                            class="form-select rounded-0"
                            required>
                        <option value="">-- Select your profile --</option>
                        <#if customers??>
                            <#list customers as c>
                                <option value="${c.customerId?c}"
                                    <#if (selectedCustomerId?? && selectedCustomerId == c.customerId) || (customer?? && customer.customerId == c.customerId)>selected</#if>>
                                    ${c.name} (${c.email})
                                </option>
                            </#list>
                        </#if>
                    </select>
                </div>

                <div class="mb-3">
                    <label for="title" class="form-label fw-bold">
                        Errand's Name
                    </label>
                    <input type="text"
                           id="title"
                           name="title"
                           value="${title!''}"
                           class="form-control rounded-0"
                           placeholder="e.g., Grocery pickup at Trader Joe's"
                           required>
                </div>

                <div class="mb-3">
                    <label for="category" class="form-label fw-bold">
                        Category
                    </label>
                    <select id="category"
                            name="category"
                            class="form-select rounded-0"
                            required>
                        <option value="">-- Select a category --</option>
                        <option value="Grocery &amp; Shopping" <#if category?? && category == "Grocery & Shopping">selected</#if>>Grocery &amp; Shopping</option>
                        <option value="Food &amp; Coffee Pickup" <#if category?? && category == "Food & Coffee Pickup">selected</#if>>Food &amp; Coffee Pickup</option>
                        <option value="Package &amp; Mail Delivery" <#if category?? && category == "Package & Mail Delivery">selected</#if>>Package &amp; Mail Delivery</option>
                        <option value="Pharmacy &amp; Essentials" <#if category?? && category == "Pharmacy & Essentials">selected</#if>>Pharmacy &amp; Essentials</option>
                        <option value="Campus &amp; Office Errands" <#if category?? && category == "Campus & Office Errands">selected</#if>>Campus &amp; Office Errands</option>
                        <option value="Other" <#if category?? && category == "Other">selected</#if>>Other</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label fw-bold">
                        Description
                    </label>
                    <textarea id="description"
                              name="description"
                              rows="4"
                              class="form-control rounded-0"
                              placeholder="Include items, pickup instructions, or drop-off details...">${description!''}</textarea>
                </div>

                <div class="mb-3">
                    <label for="location" class="form-label fw-bold">
                        Location / City
                    </label>
                    <input type="text"
                           id="location"
                           name="location"
                           value="${location!''}"
                           class="form-control rounded-0"
                           placeholder="e.g., Greensboro, NC"
                           required>
                </div>

                <div class="mb-4">
                    <label for="fee" class="form-label fw-bold">
                        Payout / Fee ($)
                    </label>
                    <input type="number"
                           id="fee"
                           name="fee"
                           step="0.01"
                           min="0"
                           value="${fee!''}"
                           class="form-control rounded-0"
                           placeholder="15.00"
                           required>
                </div>

                <div class="d-flex flex-wrap align-items-center gap-3">
                    <button type="submit"
                            class="btn btn-success rounded-1 px-4 py-2 fw-bold text-uppercase">
                        Submit Order
                    </button>

                    <a href="/orders<#if selectedCustomerId??>?customerId=${selectedCustomerId?c}<#elseif customer??>?customerId=${customer.customerId?c}</#if>"
                       class="btn btn-light border rounded-1 px-3 py-2 fw-bold text-uppercase text-dark">
                        My Orders
                    </a>

                    <a href="/customers/new"
                       class="btn btn-light border rounded-1 px-3 py-2 fw-bold text-uppercase text-dark">
                        New Here? Create a Profile
                    </a>
                </div>

            </form>

        </div>
    </div>
</section>

<footer class="py-5">
    <div class="container-lg text-center">
        <p class="text-muted mb-0">
            © 2026 ErrandRunner. All rights reserved.
        </p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>