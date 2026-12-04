<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
    return;
  }
  if (session.getAttribute("trx_id") == null) {
    response.sendRedirect("dashboard.jsp");
    return;
  }

  String trxId = (String) session.getAttribute("trx_id");
  String pay = (String) session.getAttribute("trx_payment");
  int total = (Integer) session.getAttribute("trx_total");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Animal Cafe - Success</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>

<nav class="navbar navbar-dark navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/dashboard.jsp">← Dashboard</a>
    <a class="btn btn-ghost" href="<%= request.getContextPath() %>/logout">Logout</a>
  </div>
</nav>

<div class="container py-5" style="max-width: 900px;">
  <div class="card-glass p-4 p-md-5 text-center">
    <h2 class="h-font fw-bold mb-2">Payment Success ✅</h2>
    <p class="text-cream-soft mb-4">Reservasi kamu sudah dikonfirmasi.</p>

    <div class="row g-3 justify-content-center">
      <div class="col-md-4">
        <div class="card-glass p-3">
          <div class="text-cream-soft small">Transaction ID</div>
          <div class="fw-bold"><%= trxId %></div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card-glass p-3">
          <div class="text-cream-soft small">Payment</div>
          <div class="fw-bold"><%= pay %></div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card-glass p-3">
          <div class="text-cream-soft small">Total</div>
          <div class="fw-bold">Rp <%= String.format("%,d", total).replace(',', '.') %></div>
        </div>
      </div>
    </div>

    <div class="d-flex justify-content-center gap-2 flex-wrap mt-4">
      <a class="btn btn-brand" href="<%= request.getContextPath() %>/reservation.jsp">New Reservation</a>
      <a class="btn btn-ghost" href="<%= request.getContextPath() %>/animal.jsp">Browse Animals</a>
    </div>
  </div>
</div>

</body>
</html>
