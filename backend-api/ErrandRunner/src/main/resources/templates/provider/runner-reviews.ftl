<!DOCTYPE html>
<html lang="en">

<head>
    <title>ErrandRunner - Runner Reviews</title>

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

                    <#if provider??>
                    <li>
                        <a href="/provider/profile?providerId=${provider.providerId?c}"
                           class="nav-link">
                            Profile
                        </a>
                    </li>
                    </#if>

                </ul>
            </div>

        </div>
    </div>
</header>

<section class="py-5 bg-light">

    <div class="container" style="max-width: 780px;">

        <div class="bg-white p-4 p-md-5 border border-dark-subtle mb-4">

            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div>
                    <h2 class="section-title fw-bold mb-1">
                        Reviews for ${provider.name!"Runner"}
                    </h2>
                    <p class="text-muted mb-0">
                        <#if provider?? && provider.providerId??>
                            Runner ID: #${provider.providerId?c}
                        </#if>
                    </p>
                </div>

                <div class="text-end">
                    <div class="fw-bold fs-4 text-dark">
                        <#if average??>
                            ${average} / 5.0 ★
                        <#elseif provider?? && provider.rating??>
                            ${provider.rating} / 5.0 ★
                        <#else>
                            No ratings yet
                        </#if>
                    </div>
                    <div class="text-muted small">
                        <#if reviews??>
                            ${reviews?size} <#if reviews?size == 1>review<#else>reviews</#if>
                        <#else>
                            0 reviews
                        </#if>
                    </div>
                </div>
            </div>

        </div>

        <div class="bg-white p-4 p-md-5 border border-dark-subtle">

            <h3 class="fw-bold mb-4">Customer Feedback</h3>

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
                    No customer reviews yet.
                </p>
            </#if>

            <div class="mt-4">
                <a href="/provider/dashboard" class="btn btn-outline-secondary rounded-1">
                    Back to Dashboard
                </a>
            </div>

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