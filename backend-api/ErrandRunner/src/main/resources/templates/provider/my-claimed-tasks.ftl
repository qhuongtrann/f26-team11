<!DOCTYPE html>
<html lang="en">

<head>
    <title>ErrandRunner - My Claimed Errand Tasks</title>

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
        <div class="row py-3 border-bottom">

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
                           class="nav-link text-primary">
                            My Claimed Tasks
                        </a>
                    </li>

                    <#if provider??>
                    <li>
                        <a href="/reviews/provider/${provider.providerId?c}"
                           class="nav-link">
                            My Reviews
                        </a>
                    </li>
                    </#if>

                </ul>
            </div>

        </div>
    </div>
</header>

<section class="py-5 bg-light">

    <div class="container" style="max-width: 720px;">

        <h2 class="section-title fw-bold mb-4">
            My Claimed Errand Tasks
        </h2>

        <#list tasks as task>

            <#if task.status?? && task.status?upper_case == "CLAIMED">

            <div class="bg-white p-4 p-md-5 border border-dark-subtle mb-4">

                <figure class="mb-4 text-center">
                    <img src="/images/product-thumb-1.jpg"
                         alt="${task.title}"
                         class="img-fluid w-100"
                         style="max-height: 280px; object-fit: cover;">
                </figure>

                <div class="text-center mb-4">
                    <h4 class="fw-normal mb-2">
                        ${task.title}
                    </h4>

                    <div class="text-muted mb-3">
                        &#128205; ${task.location!""}
                    </div>

                    <div class="d-flex justify-content-center align-items-center gap-2">
                        <span class="fw-bold fs-5 text-dark">
                            $${task.fee!""}
                        </span>
                        <span class="badge border border-secondary text-secondary bg-white rounded-0 fw-normal px-2 py-1">
                            In-Progress
                        </span>
                    </div>
                </div>

                <form id="finalizeForm-${task.taskId}"
                      action="/provider/task/${task.taskId}/complete"
                      method="post">

                    <div class="mb-3">
                        <label for="orderStatus-${task.taskId}" class="form-label fw-bold">
                            Order Status:
                        </label>
                        <select id="orderStatus-${task.taskId}"
                                name="orderStatus"
                                class="form-select rounded-0">
                            <option value="In-Progress" selected>In-Progress</option>
                            <option value="Completed">Completed</option>
                        </select>
                    </div>

                    <div class="mb-4">
                        <label for="proofNotes-${task.taskId}" class="form-label fw-bold">
                            Proof of Drop-off / Notes:
                        </label>
                        <input type="text"
                               id="proofNotes-${task.taskId}"
                               name="proofNotes"
                               class="form-control rounded-0"
                               placeholder="Confirmation notes/timestamp..."
                               required>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit"
                                class="btn btn-dark rounded-1 py-2">
                            Save &amp; Finalize
                        </button>
                    </div>

                </form>

                <form action="/provider/task/${task.taskId}/cancel"
                      method="post"
                      class="mt-2">
                    <div class="d-grid">
                        <button type="submit"
                                class="btn btn-outline-danger rounded-1 py-2">
                            Cancel Task
                        </button>
                    </div>
                </form>

            </div>

            </#if>

        </#list>

        <#list tasks as task>

            <#if task.status?? && task.status?upper_case == "COMPLETED">

            <div class="bg-white p-4 p-md-5 border border-dark-subtle mb-4 opacity-75">

                <figure class="mb-4 text-center">
                    <img src="/images/product-thumb-1.jpg"
                         alt="${task.title}"
                         class="img-fluid w-100"
                         style="max-height: 240px; object-fit: cover;">
                </figure>

                <div class="text-center mb-3">
                    <h4 class="fw-normal mb-2">
                        ${task.title}
                    </h4>

                    <div class="text-muted mb-2">
                        &#128205; ${task.location!""}
                    </div>

                    <div class="d-flex justify-content-center align-items-center gap-2">
                        <span class="fw-bold fs-5 text-dark">
                            $${task.fee!""}
                        </span>
                        <span class="badge border border-success text-success bg-white rounded-0 fw-normal px-2 py-1">
                            Completed
                        </span>
                    </div>
                </div>

                <div class="d-grid">
                    <button type="button" class="btn btn-secondary rounded-1 py-2" disabled>
                        Completed Task
                    </button>
                </div>

            </div>

            </#if>

        </#list>

    </div>

</section>

<footer class="py-5">
    <div class="container-lg text-center">
        <p class="text-muted mb-0">
            © 2026 ErrandRunner. All rights reserved.
        </p>
    </div>
</footer>

<script>
  document.querySelectorAll("form[id^='finalizeForm-']").forEach(function (form) {
    form.addEventListener("submit", function (event) {
      const notesInput = form.querySelector("input[name='proofNotes']");
      const notesValue = notesInput ? notesInput.value.trim() : "";
      const select = form.querySelector("select[name='orderStatus']");

      if (!notesValue) {
        event.preventDefault();
        alert("Please enter Proof of Drop-off / Notes before finalizing the task.");
        if (notesInput) {
          notesInput.focus();
        }
        return;
      }

      if (select && select.value !== "Completed") {
        event.preventDefault();
        alert("Status saved as In-Progress.");
      } else {
        alert("Task marked as Completed!");
      }
    });
  });
</script>

</body>
</html>