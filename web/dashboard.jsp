<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
    return;
  }

  String user = (String) session.getAttribute("user");
  String role = (String) session.getAttribute("role"); // <-- PENTING
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Animal Cafe - Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/dashboard.jsp">
      <span class="brand-badge me-2">AC</span>
      <span class="h-font">Animal Cafe</span>
    </a>

    <!-- NAV RIGHT -->
    <div class="ms-auto d-flex gap-2 align-items-center">
      <span class="text-cream-soft">
        Hi, <b><%= user %></b>
      </span>

      <%-- ADMIN PANEL (MUNCUL HANYA JIKA ROLE = admin) --%>
      <% if ("admin".equals(role)) { %>
        <a class="btn btn-ghost" href="<%= request.getContextPath() %>/admin.jsp">
          Admin Panel
        </a>
      <% } %>

      <a class="btn btn-ghost" href="<%= request.getContextPath() %>/logout">
        Logout
      </a>
    </div>
  </div>
</nav>

<!-- CONTENT -->
<div class="container py-5">
  <div class="mb-4">
    <h2 class="h-font fw-bold mb-1">Dashboard</h2>
    <p class="text-cream-soft mb-0">Pilih menu untuk lanjut.</p>
  </div>

  <div class="row g-4">
    <div class="col-md-6">
      <div class="card-glass overflow-hidden">
        <img class="img-cover"
             src="<%= request.getContextPath() %>/assets/img/animals-capybara.jpg"
             alt="Animals">
        <div class="p-4">
          <h4 class="h-font fw-bold mb-2">Animals</h4>
          <p class="text-cream-soft mb-3">
            Lihat daftar hewan yang bisa kamu pilih.
          </p>
          <a class="btn btn-brand"
             href="<%= request.getContextPath() %>/animal.jsp">
            Open Animals
          </a>
        </div>
      </div>
    </div>

    <div class="col-md-6">
      <div class="card-glass overflow-hidden">
        <img class="img-cover"
             src="<%= request.getContextPath() %>/assets/img/reservation.jpg"
             alt="Reservation">
        <div class="p-4">
          <h4 class="h-font fw-bold mb-2">Reservation</h4>
          <p class="text-cream-soft mb-3">
            Buat booking kunjungan kamu (tanggal & jam).
          </p>
          <a class="btn btn-brand"
             href="<%= request.getContextPath() %>/reservation.jsp">
            Make Reservation
          </a>
        </div>
      </div>
    </div>
  </div>
</div>

</body>
</html>
