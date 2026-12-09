<#ftl output_format="HTML">
<!DOCTYPE html>
<html>
<head>
    <title>Create Your Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5" style="max-width: 640px;">

    <h2>Create Your Profile</h2>
    <p class="text-muted">New to ErrandRunner? Make a profile so you can place orders.</p>

    <#if error??>
        <div class="alert alert-danger">${error}</div>
    </#if>

    <form action="/customers" method="post">

        <div class="mb-3">
            <label class="form-label fw-bold" for="name">Full name</label>
            <input type="text" class="form-control" id="name" name="name" maxlength="255" value="${(form.name)!''}" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-bold" for="email">Email</label>
            <input type="email" class="form-control" id="email" name="email" maxlength="255" value="${(form.email)!''}" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-bold" for="password">Password</label>
            <input type="password" class="form-control" id="password" name="password" minlength="8" maxlength="100" required>
            <div class="form-text">At least 8 characters.</div>
        </div>

        <div class="mb-3">
            <label class="form-label fw-bold" for="address">Address <span class="text-muted fw-normal">(optional)</span></label>
            <input type="text" class="form-control" id="address" name="address" maxlength="255" value="${(form.address)!''}">
        </div>

        <button type="submit" class="btn btn-primary">Create profile</button>
        <a href="/orders" class="btn btn-link">I already have a profile</a>
    </form>

</div>
</body>
</html>
