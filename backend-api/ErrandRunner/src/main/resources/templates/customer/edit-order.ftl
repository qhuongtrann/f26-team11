<#ftl output_format="HTML">
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Change Your Order - ErrandRunner</title>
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
          <li class="nav-item"><a href="/orders" class="nav-link text-primary">My Orders</a></li>
        </ul>
      </div>
    </div>
  </div>
</header>

<section class="py-5 bg-light">
  <div class="container-lg">
    <div class="row justify-content-center">
      <div class="col-md-7 bg-white p-5 border border-dark-subtle">
        <h2 class="section-title mb-2">Change Your Order</h2>
        <p class="text-muted mb-4">Status: ${(task.status)!"-"}</p>

        <#if task.customer??>
            <#assign backLink = "/orders?customerId=" + task.customer.customerId?c>
        <#else>
            <#assign backLink = "/orders">
        </#if>

        <#if blocked??>
            <div class="alert alert-warning">${blocked}</div>
            <a href="${backLink}" class="btn btn-outline-primary rounded-0">Back to my orders</a>
        <#else>
            <#if error??>
                <div class="alert alert-danger">${error}</div>
            </#if>

            <form action="/orders/${task.taskId?c}/update" method="post">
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

                <button type="submit" class="btn btn-primary rounded-1 py-2 px-4 text-uppercase fs-7">Save changes</button>
                <a href="${backLink}" class="btn btn-link">Cancel</a>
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