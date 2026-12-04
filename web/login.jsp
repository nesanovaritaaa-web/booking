<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String err = (String) request.getAttribute("error");
  if (session.getAttribute("user") != null) {
    response.sendRedirect("dashboard.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Animal Cafe - Login</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>

<body class="hero">
<nav class="navbar navbar-expand-lg navbar-dark fixed-top navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/login.jsp">
      <span class="brand-badge me-2">AC</span>
      <span class="h-font">Animal Cafe</span>
    </a>
  </div>
</nav>

<div class="container d-flex align-items-center" style="min-height:100vh; padding-top:90px;">
  <div class="row g-4 w-100 align-items-center">

    <div class="col-lg-7">
      <h1 class="display-5 h-font fw-bold mb-3">Warm vibes. Cute animals. Cozy cafe.</h1>
      <p class="lead text-cream-soft mb-4">
        Login dulu, lalu pilih <b>Animals</b>, buat <b>Reservation</b>, dan lanjut ke <b>Transaction</b>.
      </p>

      <div class="d-flex gap-2 flex-wrap">
        <span class="chip">🦫 Capybara</span>
        <span class="chip">🐱 Cats</span>
        <span class="chip">🦊 Foxes</span>
      </div>
    </div>

    <div class="col-lg-5">
      <div class="card-glass p-4 p-md-5">
        <h3 class="h-font fw-bold mb-1">Login</h3>
        <p class="text-cream-soft mb-4">Masukkan username & password.</p>

        <% if (err != null) { %>
          <div class="alert alert-danger py-2 mb-3"><%= err %></div>
        <% } boolean DEV_MODE = false; // ubah true kalau mau tampil

        %>

        <form action="<%= request.getContextPath() %>/login" method="post">
          <div class="mb-3">
            <label class="form-label text-cream-soft">Username</label>
            <input class="form-control" name="username" type="text" placeholder="contoh: user" required />
          </div>

          <div class="mb-3">
            <label class="form-label text-cream-soft">Password</label>
            <input class="form-control" name="password" type="password" placeholder="contoh: 123" required />
          </div>

          <button class="btn btn-brand w-100" type="submit">Login</button>

  <% if (DEV_MODE) { %>
  <div class="text-center text-cream-soft small mt-3">
    Demo akun: <b>user / 123</b> &nbsp; • &nbsp; admin: <b>admin / 123</b>
  </div>
<% } %>

          </div>
        </form>
      </div>
    </div>

  </div>
</div>

</body>
</html>
