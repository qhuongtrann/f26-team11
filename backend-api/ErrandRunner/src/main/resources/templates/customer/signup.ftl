<#ftl output_format="HTML">
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Create Your Profile - ErrandRunner</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/vendor.css">
    <link rel="stylesheet" href="/style.css">
    <link rel="stylesheet" href="/styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700&family=Open+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap" rel="stylesheet">
</head>
<body>
<header>
  <div class="container-fluid">
    <div class="row py-3 border-bottom align-items-center">
      <div class="col-sm-4 col-lg-3 text-center text-sm-start">
        <a href="/" class="text-decoration-none"><h2 class="text-primary fw-bold mb-0">ErrandRunner</h2></a>
      </div>
      <div class="col-sm-8 col-lg-9">
        <ul class="navbar-nav list-unstyled d-flex flex-row gap-3 gap-lg-4 justify-content-center justify-content-lg-end flex-wrap align-items-center mb-0 fw-bold text-uppercase">
          <li class="nav-item"><a href="/" class="nav-link">Home</a></li>
          <li class="nav-item"><a href="/customer/request" class="nav-link">Post Task</a></li>
          <li class="nav-item"><a href="/orders" class="nav-link">My Orders</a></li>
        </ul>
      </div>
    </div>
  </div>
</header>

<section class="py-5 bg-light">
  <div class="container-lg">
    <div class="row justify-content-center">
      <div class="col-md-7 bg-white p-5 border border-dark-subtle">
        <h2 class="section-title mb-2">Create Your Profile</h2>
        <p class="text-muted mb-4">New to ErrandRunner? Make a profile so you can place orders.</p>

        <#if error??>
            <div class="alert alert-danger">${error}</div>
        </#if>

        <form action="/customers" method="post">
            <div class="mb-3">
                <label class="form-label fw-bold" for="name">Full name</label>
                <input type="text" class="form-control rounded-0" id="name" name="name" maxlength="255" value="${(form.name)!''}" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold" for="email">Email</label>
                <input type="email" class="form-control rounded-0" id="email" name="email" maxlength="255" value="${(form.email)!''}" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold" for="password">Password</label>
                <input type="password" class="form-control rounded-0" id="password" name="password" minlength="8" maxlength="100" required>
                <div class="form-text">At least 8 characters.</div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold" for="address">Address <span class="text-muted fw-normal">(optional)</span></label>
                <input type="text" class="form-control rounded-0" id="address" name="address" maxlength="255" value="${(form.address)!''}">
            </div>

            <button type="submit" class="btn btn-primary rounded-1 py-2 px-4 text-uppercase fs-7">Create profile</button>
            <a href="/orders" class="btn btn-link">I already have a profile</a>
        </form>
      </div>
    </div>
  </div>
</section>

<footer class="py-5">
  <div class="container-lg text-center">
    <p class="text-muted mb-0">© 2026 ErrandRunner. All rights reserved.</p>
  </div>
</footer>
</body>
</html>