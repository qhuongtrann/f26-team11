<#ftl output_format="HTML">
<!DOCTYPE html>
<html lang="en">
  <head>
    <title>Leave Review - ErrandRunner</title>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@9/swiper-bundle.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-KK94CHFLLe+nY2dmCWGMq91rCGa5gtU4mk92HdvYe+M/SXH301p5ILy+dN9+nJOZ" crossorigin="anonymous">
    <link rel="stylesheet" type="text/css" href="/css/vendor.css">
    <link rel="stylesheet" type="text/css" href="/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700&family=Open+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap" rel="stylesheet">
  </head>

  <body>

    <!-- Header -->
    <header>
      <div class="container-fluid">
        <div class="row py-3 border-bottom">

          <div class="col-sm-4 col-lg-2 text-center text-sm-start d-flex gap-3 justify-content-center justify-content-md-start">
            <div class="d-flex align-items-center my-3 my-sm-0">
              <a href="/" class="text-decoration-none">
                <h2 class="text-primary fw-bold mb-0">ErrandRunner</h2>
              </a>
            </div>
          </div>

          <div class="col-lg-10">
            <ul class="navbar-nav list-unstyled d-flex flex-row gap-3 gap-lg-4 justify-content-center justify-content-lg-end flex-wrap align-items-center mb-0 fw-bold text-uppercase text-dark px-lg-3">
              <li class="nav-item">
                <a href="/" class="nav-link">Home</a>
              </li>
              <li class="nav-item">
                <a href="/orders/new" class="nav-link">Place Order</a>
              </li>
              <li class="nav-item">
                <a href="/orders" class="nav-link">My Orders</a>
              </li>
            </ul>
          </div>

        </div>
      </div>
    </header>

    <!-- Main Section -->
    <section class="py-5 bg-light">
      <div class="container-lg">
        <div class="row justify-content-center">
          <div class="col-md-6 bg-white p-5 border border-dark-subtle">

            <h2 class="section-title mb-3">Leave a Review</h2>
            <#if task??>
              <p class="text-muted mb-4">
                Rate your completed errand: <strong>${task.title!""}</strong>
              </p>
            <#else>
              <p class="text-muted mb-4">
                Share your rating and feedback for your runner.
              </p>
            </#if>

            <#if error??>
              <div class="alert alert-danger">${error}</div>
            </#if>

            <#if blocked?? && blocked?has_content>
              <div class="alert alert-warning mb-4">${blocked}</div>
              <a href="/orders" class="btn btn-outline-secondary rounded-1 py-2 px-4 text-uppercase fs-7">Back to My Orders</a>
            <#else>
              <form action="/reviews/create" method="post">
                <#if task?? && task.taskId??>
                  <input type="hidden" name="taskId" value="${task.taskId?c}">
                <#elseif taskId??>
                  <input type="hidden" name="taskId" value="${taskId?c}">
                </#if>

                <div class="mb-3">
                  <label for="stars" class="form-label fw-bold">Rating</label>
                  <select id="stars" class="form-select rounded-0" name="stars" required>
                    <option value="1" <#if stars?? && stars == 1>selected</#if>>1 Star</option>
                    <option value="2" <#if stars?? && stars == 2>selected</#if>>2 Stars</option>
                    <option value="3" <#if stars?? && stars == 3>selected</#if>>3 Stars</option>
                    <option value="4" <#if stars?? && stars == 4>selected</#if>>4 Stars</option>
                    <option value="5" <#if !(stars??) || stars == 5>selected</#if>>5 Stars</option>
                  </select>
                </div>

                <div class="mb-3">
                  <label for="comment" class="form-label fw-bold">Comment</label>
                  <textarea id="comment"
                            class="form-control rounded-0"
                            rows="4"
                            maxlength="255"
                            name="comment"
                            placeholder="Write a quick note about your runner...">${comment!""}</textarea>
                </div>

                <div class="d-flex flex-wrap gap-2 mt-4">
                  <button type="submit" class="btn btn-primary rounded-1 py-2 px-4 text-uppercase fs-7">
                    Submit Review
                  </button>
                  <a href="/orders" class="btn btn-outline-secondary rounded-1 py-2 px-4 text-uppercase fs-7">
                    My Orders
                  </a>
                </div>
              </form>
            </#if>

          </div>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer class="py-5">
      <div class="container-lg text-center">
        <p class="text-muted mb-0">© 2026 ErrandRunner. All rights reserved.</p>
      </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ENjdO4Dr2bkBIFxQpeoTz1HIcje39Wm4jDKdf19U8gI4ddQ3GYNS7NTKfAdVQSZe" crossorigin="anonymous"></script>
  </body>
</html>