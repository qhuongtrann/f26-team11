<#ftl output_format="HTML">
<!DOCTYPE html>
<html>
<head>
    <title>Change Your Order</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5" style="max-width: 640px;">

    <h2>Change Your Order</h2>
    <p class="text-muted">Status: ${(task.status)!"-"}</p>

    <#if task.customer??>
        <#assign backLink = "/orders?customerId=" + task.customer.customerId?c>
    <#else>
        <#assign backLink = "/orders">
    </#if>

    <#if blocked??>
        <div class="alert alert-warning">${blocked}</div>
        <a href="${backLink}" class="btn btn-outline-dark">Back to my orders</a>
    <#else>

        <#if error??>
            <div class="alert alert-danger">${error}</div>
        </#if>

        <form action="/orders/${task.taskId?c}/update" method="post">

            <div class="mb-3">
                <label class="form-label fw-bold">Task title</label>
                <input type="text" class="form-control" name="title" maxlength="255" value="${(form.title)!''}" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Description</label>
                <textarea class="form-control" name="description" rows="4" maxlength="255" required>${(form.description)!''}</textarea>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Category <span class="text-muted fw-normal">(optional)</span></label>
                <input type="text" class="form-control" name="category" maxlength="255" value="${(form.category)!''}">
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Location</label>
                <input type="text" class="form-control" name="location" maxlength="255" value="${(form.location)!''}" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Fee ($)</label>
                <input type="number" step="0.01" min="0.01" class="form-control" name="fee" value="${(form.fee)!''}" required>
            </div>

            <button type="submit" class="btn btn-primary">Save changes</button>
            <a href="${backLink}" class="btn btn-link">Cancel</a>
        </form>
    </#if>

</div>
</body>
</html>
