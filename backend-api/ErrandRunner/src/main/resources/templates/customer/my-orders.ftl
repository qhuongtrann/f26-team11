<#ftl output_format="HTML">
<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Orders - ErrandRunner</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/vendor.css">
    <link rel="stylesheet" href="/style.css">
</head>
<body class="bg-light">
<header class="bg-white">
  <div class="container-fluid">
    <div class="row py-3 border-bottom align-items-center">
      <div class="col-sm-4 col-lg-3 text-center text-sm-start">
        <a href="/" class="text-decoration-none"><h2 class="text-primary fw-bold mb-0">ErrandRunner</h2></a>
      </div>
      <div class="col-sm-8 col-lg-9">
        <ul class="navbar-nav list-unstyled d-flex flex-row gap-3 gap-lg-4 justify-content-center justify-content-lg-end flex-wrap align-items-center mb-0 fw-bold text-uppercase">
          <li class="nav-item"><a href="/" class="nav-link">Home</a></li>
          <li class="nav-item"><a href="/customer/request" class="nav-link">Post Task</a></li>
          <li class="nav-item"><a href="/orders/new" class="nav-link">Place Order</a></li>
          <li class="nav-item active"><a href="/orders" class="nav-link text-primary">My Orders</a></li>
        </ul>
      </div>
    </div>
  </div>
</header>

<section class="py-5 bg-light">
  <div class="container-lg">
    <div class="bg-white p-4 p-md-5 border border-dark-subtle">
      <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
        <h2 class="section-title mb-0">My Orders</h2>
        <div class="d-flex gap-2">
          <a href="/customers/new" class="btn btn-outline-primary rounded-1 text-uppercase fs-7">Create Profile</a>
          <a href="/orders/new" class="btn btn-primary rounded-1 text-uppercase fs-7">Place an Order</a>
        </div>
      </div>

      <#if success??>
        <div class="alert alert-success">${success}</div>
      </#if>
      <#if error??>
        <div class="alert alert-danger">${error}</div>
      </#if>

      <form action="/orders" method="get" class="row g-2 align-items-end mb-4">
        <div class="col-md-6">
          <label class="form-label fw-bold">Select Customer Account</label>
          <select name="customerId" class="form-select rounded-0" onchange="this.form.submit()">
            <option value="">-- choose your profile --</option>
            <#list customers as c>
              <option value="${c.customerId?c}" <#if customer?? && customer.customerId == c.customerId>selected</#if>>
                ${c.name} (${c.email})
              </option>
            </#list>
          </select>
        </div>
      </form>

      <#if rows??>
        <table class="table align-middle">
          <thead>
          <tr>
              <th>Title</th>
              <th>Location</th>
              <th>Category</th>
              <th>Fee</th>
              <th>Status</th>
              <th>Actions</th>
          </tr>
          </thead>
          <tbody>
          <#list rows as row>
              <#assign task = row.task>
              <tr>
                  <td>${task.title}</td>
                  <td>${task.location!""}</td>
                  <td>${task.category!""}</td>
                  <td>$${task.fee!""}</td>
                  <td>${task.status!""}</td>
                  <td>
                    <div class="d-flex flex-wrap gap-2">
                      <#if row.canChange>
                        <a href="/orders/${task.taskId?c}/edit" class="btn btn-sm btn-outline-secondary rounded-1">Edit</a>
                        <form action="/orders/${task.taskId?c}/cancel" method="post" class="d-inline">
                          <button type="submit" class="btn btn-sm btn-outline-danger rounded-1">Cancel</button>
                        </form>
                      </#if>
                      <#if row.canReview>
                        <a href="/reviews/new?taskId=${task.taskId?c}" class="btn btn-sm btn-primary rounded-1">Leave Review</a>
                      <#elseif row.stars??>
                        <span class="badge bg-success">Reviewed (${row.stars}/5 ★)</span>
                      </#if>
                    </div>
                  </td>
              </tr>
          </#list>
          </tbody>
        </table>
      <#else>
        <p class="text-muted mb-0">Choose a customer profile above to view orders and leave reviews on completed errands.</p>
      </#if>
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