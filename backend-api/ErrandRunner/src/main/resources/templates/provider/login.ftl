<!DOCTYPE html>
<html lang="en">

<head>
    <title>Runner Login - ErrandRunner</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="/css/vendor.css">
    <link rel="stylesheet" type="text/css" href="/styles.css">
</head>

<body class="bg-light">

<header>
    <div class="container-fluid">
        <div class="row py-3 border-bottom bg-white align-items-center">

            <div class="col-md-6">
                <a href="/" class="text-decoration-none">
                    <h2 class="text-primary fw-bold mb-0">
                        ErrandRunner
                    </h2>
                </a>
            </div>

            <div class="col-md-6 text-end">
                <a href="/" class="btn btn-outline-secondary">
                    Home
                </a>
            </div>

        </div>
    </div>
</header>

<section class="py-5">

    <div class="container">

        <div class="row justify-content-center">

            <div class="col-md-5">

                <div class="card shadow">

                    <div class="card-body p-4">

                        <h2 class="mb-4">
                            Runner Login
                        </h2>

                        <#if error??>
                            <div class="alert alert-danger">
                                ${error}
                            </div>
                        </#if>

                        <form action="/provider/login"
                              method="post">

                            <div class="mb-3">
                                <label class="form-label">Email</label>

                                <input type="email"
                                       name="email"
                                       class="form-control"
                                       required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Password</label>

                                <input type="password"
                                       name="password"
                                       class="form-control"
                                       required>
                            </div>

                            <button type="submit"
                                    class="btn btn-primary w-100">
                                Login
                            </button>

                        </form>

                        <hr>

                        <a href="/provider/register">
                            Don't have an account? Register here
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>