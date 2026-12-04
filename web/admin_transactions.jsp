<%-- 
    Document   : admin_transactions
    Created on : 21 Dec 2025, 20.30.21
    Author     : nesan
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Tx, util.Store" %>
<%
  if (session.getAttribute("user") == null || !"admin".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
  }
  List<Tx> txs = Store.TRANSACTIONS;
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Admin - Transactions</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark fixed-top navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/admin.jsp">
      <span class="brand-badge me-2">AC</span>
      <span class="h-font">Admin</span>
    </a>
    <div class="ms-auto">
      <a class="btn btn-ghost" href="<%= request.getContextPath() %>/admin.jsp">Back</a>
    </div>
  </div>
</nav>

<div class="container" style="padding-top:100px; padding-bottom:40px;">
  <div class="card-glass p-4">
    <h2 class="h-font fw-bold mb-2">Transactions</h2>
    <p class="text-cream-soft mb-4">Daftar transaksi yang terjadi.</p>

    <div class="table-responsive">
      <table class="table table-dark table-borderless align-middle mb-0">
        <thead>
          <tr>
            <th>Tx ID</th>
            <th>Reservation ID</th>
            <th>User</th>
            <th>Method</th>
            <th>Promo</th>
            <th>Amount</th>
          </tr>
        </thead>
        <tbody>
        <% if (txs.isEmpty()) { %>
          <tr><td colspan="6" class="text-center text-cream-soft py-4">Belum ada transaksi.</td></tr>
        <% } else { for (Tx t : txs) { %>
          <tr>
            <td><%= t.getTxId() %></td>
            <td><%= t.getReservationId() %></td>
            <td><%= t.getUser() %></td>
            <td><%= t.getPaymentMethod() %></td>
            <td><%= (t.getPromo()==null? "-" : t.getPromo()) %></td>
            <td>Rp <%= t.getAmount() %></td>
          </tr>
        <% } } %>
        </tbody>
      </table>
    </div>
  </div>
</div>
</body>
</html>
