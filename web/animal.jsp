<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Animal Cafe - Animals</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>

<nav class="navbar navbar-dark navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/dashboard.jsp">← Back</a>
    <a class="btn btn-ghost" href="<%= request.getContextPath() %>/logout">Logout</a>
  </div>
</nav>

<div class="container py-5">
  <h2 class="h-font fw-bold mb-1">Animals</h2>
  <p class="text-cream-soft mb-4">Pilih hewan favorit kamu untuk pengalaman terbaik.</p>

  <div class="row g-4">

    <!-- CAPYBARA (CLICKABLE) -->
    <div class="col-md-4">
      <a href="<%= request.getContextPath() %>/reservation.jsp?animal=Capybara"
         class="text-decoration-none text-reset d-block h-100">

        <div class="card-glass overflow-hidden h-100">
          <img class="img-cover" src="<%= request.getContextPath() %>/assets/img/animals-capybara.jpg" alt="Capybara">
          <div class="p-4">
            <h5 class="h-font fw-bold mb-1">Capybara</h5>
            <p class="text-cream-soft mb-0">Calm & friendly. Cocok untuk first timer.</p>
          </div>
        </div>

      </a>
    </div>

    <!-- CATS (CLICKABLE) -->
    <div class="col-md-4">
      <a href="<%= request.getContextPath() %>/reservation.jsp?animal=Cats"
         class="text-decoration-none text-reset d-block h-100">

        <div class="card-glass overflow-hidden h-100">
          <img class="img-cover" src="<%= request.getContextPath() %>/assets/img/animals-cat.jpg" alt="Cats">
          <div class="p-4">
            <h5 class="h-font fw-bold mb-1">Cats</h5>
            <p class="text-cream-soft mb-0">Cozy & playful. Mood booster banget.</p>
          </div>
        </div>

      </a>
    </div>

    <!-- FOXES (CLICKABLE) -->
    <div class="col-md-4">
      <a href="<%= request.getContextPath() %>/reservation.jsp?animal=Foxes"
         class="text-decoration-none text-reset d-block h-100">

        <div class="card-glass overflow-hidden h-100">
          <img class="img-cover" src="<%= request.getContextPath() %>/assets/img/animals-fox.jpg" alt="Foxes">
          <div class="p-4">
            <h5 class="h-font fw-bold mb-1">Foxes</h5>
            <p class="text-cream-soft mb-0">Energetic. Tersedia di sesi tertentu.</p>
          </div>
        </div>

      </a>
    </div>

  </div>

  <!-- OPTIONAL: tombol cadangan kalau user gak klik card -->
  <div class="mt-4 d-flex flex-wrap gap-2">
    <a class="btn btn-brand" href="<%= request.getContextPath() %>/reservation.jsp">Continue to Reservation</a>
    <span class="text-cream-soft align-self-center">klik salah satu untuk pilih animal.</span>
  </div>
</div>

</body>
</html>
