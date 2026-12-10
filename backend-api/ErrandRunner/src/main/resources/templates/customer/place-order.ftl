<#ftl output_format="HTML">
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Place an Order - ErrandRunner</title>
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
        <h2 class="section-title mb-2">Place an Order</h2>
        <p class="text-muted mb-4">Tell us what you need done and a runner can claim it.</p>

        <#if success??>
            <div class="alert alert-success">${success}</div>
        </#if>
        <#if error??>
            <div class="alert alert-danger">${error}</div>
        </#if>

        <#if customers?size == 0>
            <div class="alert alert-info">There are no customer profiles yet. <a href="/customers/new">Create one</a> to place an order.</div>
        <#else>
        <form action="/orders" method="post">
            <div class="mb-3">
                <label class="form-label fw-bold">Ordering as</label>
                <select class="form-select rounded-0" name="customerId" required>
                    <option value="">-- choose your account --</option>
                    <#list customers as c>
                        <option value="${c.customerId?c}" <#if "${(form.customerId)!''}" == "${c.customerId?c}">selected</#if>>${c.name} (${c.email})</option>
                    </#list>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Task title</label>
                <input type="text" class="form-control rounded-0" name="title" maxlength="255" value="${(form.title)!''}" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Description</label>
                <textarea class="form-control rounded-0" name="description" rows="4" maxlength="255" required>${(form.description)!''}</textarea>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Category <span class="text-muted fw-normal">(optional)</span></label>
                <input type="text" class="form-control rounded-0" name="category" maxlength="255" value="${(form.category)!''}">
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Location</label>
                <input type="text" class="form-control rounded-0" name="location" maxlength="255" value="${(form.location)!''}" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Fee ($)</label>
                <input type="number" step="0.01" min="0.01" class="form-control rounded-0" name="fee" value="${(form.fee)!''}" required>
            </div>

            <button type="submit" class="btn btn-primary rounded-1 py-2 px-4 text-uppercase fs-7">Submit order</button>
            <a href="/orders" class="btn btn-link">My orders</a>
            <a href="/customers/new" class="btn btn-link">New here? Create a profile</a>
        </form>
        </#if>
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