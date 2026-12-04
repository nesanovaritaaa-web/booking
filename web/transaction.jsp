<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="util.Store, model.Reservation" %>
<%
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
    return;
  }

  Integer rid = (Integer) session.getAttribute("r_id");
  Integer totalSession = (Integer) session.getAttribute("r_total");
  if (rid == null || totalSession == null) {
    response.sendRedirect("reservation.jsp");
    return;
  }

  Reservation r = Store.findReservation(rid);
  if (r == null) {
    // data reservation tidak ketemu (misal Store ke-reset saat redeploy)
    response.sendRedirect("reservation.jsp");
    return;
  }

  String date = r.getVisitDate();
  String time = r.getVisitTime();
  String animal = r.getAnimal();
  int pax = r.getPax();
  String notes = r.getNotes();
  int total = totalSession; // total dari session (nanti berubah kalau pakai promo)
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Animal Cafe - Transaction</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>

<nav class="navbar navbar-dark navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/reservation.jsp">← Back</a>
    <a class="btn btn-ghost" href="<%= request.getContextPath() %>/logout">Logout</a>
  </div>
</nav>

<div class="container py-5" style="max-width: 1050px;">
  <h2 class="h-font fw-bold mb-1">Transaction</h2>
  <p class="text-cream-soft mb-4">Cek ringkasan lalu pilih pembayaran.</p>

  <div class="row g-4">
    <div class="col-lg-6">
      <div class="card-glass p-4 p-md-5">
        <h4 class="h-font fw-bold mb-3">Booking Summary</h4>

        <div class="d-flex justify-content-between mb-2">
          <span class="text-cream-soft">Reservation ID</span><b>#<%= rid %></b>
        </div>
        <div class="d-flex justify-content-between mb-2">
          <span class="text-cream-soft">Date</span><b><%= date %></b>
        </div>
        <div class="d-flex justify-content-between mb-2">
          <span class="text-cream-soft">Time</span><b><%= time %></b>
        </div>
        <div class="d-flex justify-content-between mb-2">
          <span class="text-cream-soft">Animal</span><b><%= animal %></b>
        </div>
        <div class="d-flex justify-content-between mb-2">
          <span class="text-cream-soft">Visitors</span><b><%= pax %></b>
        </div>

        <hr class="soft my-3">

        <div class="d-flex justify-content-between align-items-center">
          <span class="text-cream-soft">Total</span>
          <span class="h-font fw-bold fs-3">
            Rp <%= String.format("%,d", total).replace(',', '.') %>
          </span>
        </div>

        <div class="mt-3">
          <div class="text-cream-soft">Notes</div>
          <div><%= (notes == null || notes.trim().isEmpty()) ? "-" : notes %></div>
        </div>
      </div>
    </div>

    <div class="col-lg-6">
      <div class="card-glass p-4 p-md-5">
        <h4 class="h-font fw-bold mb-3">Payment</h4>

        <form action="<%= request.getContextPath() %>/transaction" method="post">
          <div class="mb-3">
            <label class="form-label text-cream-soft">Payment Method</label>
            <select class="form-select" name="paymentMethod" required>
              <option value="">Select</option>
              <option value="QRIS">QRIS</option>
              <option value="VA_BCA">Virtual Account - BCA</option>
              <option value="VA_MANDIRI">Virtual Account - Mandiri</option>
              <option value="E_WALLET">E-Wallet</option>
            </select>
          </div>

          <div class="mb-3">
            <label class="form-label text-cream-soft">Promo Code (optional)</label>
            <input class="form-control" type="text" name="promo" placeholder="contoh: ANIMAL10">
          </div>

          <button class="btn btn-brand w-100" type="submit">Pay & Confirm</button>
          <div class="text-cream-soft small mt-3">Promo demo: <b>ANIMAL10</b> (diskon 10%)</div>
        </form>
      </div>
    </div>
  </div>
</div>

</body>
</html>
