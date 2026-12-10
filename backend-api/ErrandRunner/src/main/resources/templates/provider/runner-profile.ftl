<!DOCTYPE html>
<html lang="en">

<head>
    <title>ErrandRunner - Runner Profile &amp; Reviews</title>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="/css/vendor.css">
    <link rel="stylesheet" href="/style.css">
</head>

<body class="bg-light">

<header class="bg-white">
    <div class="container-fluid">
        <div class="row py-3 border-bottom align-items-center">

            <div class="col-lg-3">
                <a href="/" class="text-decoration-none">
                    <h2 class="text-primary fw-bold mb-0">
                        ErrandRunner
                    </h2>
                </a>
            </div>

            <div class="col-lg-9">
                <ul class="navbar-nav list-unstyled d-flex flex-row gap-4 justify-content-end align-items-center mb-0 fw-bold text-uppercase">

                    <li>
                        <a href="/provider/dashboard"
                           class="nav-link">
                            Browse Tasks
                        </a>
                    </li>

                    <li>
                        <a href="/provider/claimed"
                           class="nav-link">
                            My Claimed Tasks
                        </a>
                    </li>

                    <li>
                        <a href="/provider/profile"
                           class="nav-link text-primary">
                            Profile &amp; Reviews
                        </a>
                    </li>

                    <li>
                        <a href="/logout"
                           class="btn btn-sm btn-outline-danger rounded-1">
                            Log Out
                        </a>
                    </li>

                </ul>
            </div>

        </div>
    </div>
</header>

<section class="py-5 bg-light">

    <div class="container" style="max-width: 780px;">

        <div class="bg-white p-4 p-md-5 border border-dark-subtle mb-4">

            <div class="d-flex flex-wrap justify-content-between align-items-start gap-3 mb-4">
                <div>
                    <h2 class="section-title fw-bold mb-1">
                        ${provider.name!""}
                    </h2>
                    <p class="text-muted mb-0">
                        Runner ID: #${provider.providerId?c}
                    </p>
                </div>

                <a href="/logout" class="btn btn-outline-danger rounded-1">
                    Log Out
                </a>
            </div>

            <div class="row g-3">
                <div class="col-sm-6">
                    <div class="p-3 bg-light border">
                        <div class="text-muted small text-uppercase fw-bold">Email</div>
                        <div class="fw-semibold mt-1">${provider.email!""}</div>
                    </div>
                </div>

                <div class="col-sm-3">
                    <div class="p-3 bg-light border">
                        <div class="text-muted small text-uppercase fw-bold">Age</div>
                        <div class="fw-semibold mt-1">${provider.age!""}</div>
                    </div>
                </div>

                <div class="col-sm-3">
                    <div class="p-3 bg-light border">
                        <div class="text-muted small text-uppercase fw-bold">Rating</div>
                        <div class="fw-semibold mt-1">
                            <#if average??>
                                ${average} / 5.0 ★
                            <#elseif provider.rating??>
                                ${provider.rating} / 5.0 ★
                            <#else>
                                No ratings yet
                            </#if>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <div class="bg-white p-4 p-md-5 border border-dark-subtle">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="fw-bold mb-0">Customer Reviews</h3>
                <span class="badge bg-dark rounded-0">
                    ${reviews?size} <#if reviews?size == 1>Review<#else>Reviews</#if>
                </span>
            </div>

            <#if reviews?? && (reviews?size > 0)>
                <div class="d-flex flex-column gap-3">
                    <#list reviews as review>
                        <div class="p-3 border bg-light">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span class="fw-bold text-dark">
                                    ${review.stars!0} / 5 ★
                                </span>
                                <span class="text-muted small">
                                    <#if review.task?? && review.task.title??>
                                        Task: ${review.task.title}
                                    </#if>
                                </span>
                            </div>
                            <p class="mb-0 text-dark">
                                <#if review.comment?? && review.comment?has_content>
                                    ${review.comment}
                                <#else>
                                    <span class="text-muted fst-italic">No comment left.</span>
                                </#if>
                            </p>
                        </div>
                    </#list>
                </div>
            <#else>
                <p class="text-muted mb-0">
                    No customer reviews yet. Completed errands with reviews will appear here.
                </p>
            </#if>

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

</body>
</html>