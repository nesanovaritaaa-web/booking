<%-- 
    Document   : admin
    Created on : 21 Dec 2025, 20.28.11
    Author     : nesan
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Reservation, util.Store" %>
<%
  if (session.getAttribute("user") == null || !"admin".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
  }
  List<Reservation> list = Store.RESERVATIONS;
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Admin - Reservation</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark fixed-top navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/dashboard.jsp">
      <span class="brand-badge me-2">AC</span>
      <span class="h-font">Animal Cafe</span>
    </a>

    <div class="ms-auto d-flex gap-2">
      <a class="btn btn-ghost" href="<%= request.getContextPath() %>/admin_reservation_form.jsp">+ New Reservation</a>
      <a class="btn btn-ghost" href="<%= request.getContextPath() %>/admin_transactions.jsp">Transactions</a>
      <a class="btn btn-ghost" href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
  </div>
</nav>

<div class="container" style="padding-top:100px; padding-bottom:40px;">
  <div class="card-glass p-4">
    <h2 class="h-font fw-bold mb-2">Admin Panel</h2>
    <p class="text-cream-soft mb-4">Kelola data reservation (CRUD) tanpa database.</p>

    <div class="table-responsive">
      <table class="table table-dark table-borderless align-middle mb-0">
        <thead>
          <tr>
            <th>ID</th>
            <th>User</th>
            <th>Date</th>
            <th>Time</th>
            <th>Animal</th>
            <th>Pax</th>
            <th>Total</th>
            <th>Status</th>
            <th style="width:180px;">Action</th>
          </tr>
        </thead>
        <tbody>
        <% if (list.isEmpty()) { %>
          <tr><td colspan="9" class="text-center text-cream-soft py-4">Belum ada reservation.</td></tr>
        <% } else { 
            for (Reservation r : list) { %>
          <tr>
            <td><%= r.getId() %></td>
            <td><%= r.getUser() %></td>
            <td><%= r.getVisitDate() %></td>
            <td><%= r.getVisitTime() %></td>
            <td><%= r.getAnimal() %></td>
            <td><%= r.getPax() %></td>
            <td>Rp <%= r.getTotal() %></td>
            <td><%= r.getStatus() %></td>
            <td>
              <a class="btn btn-sm btn-brand" href="<%= request.getContextPath() %>/admin_reservation_form.jsp?id=<%= r.getId() %>">Edit</a>
              <a class="btn btn-sm btn-ghost" href="<%= request.getContextPath() %>/adminReservationDelete?id=<%= r.getId() %>"
                 onclick="return confirm('Delete reservation ID <%= r.getId() %>?')">Delete</a>
            </td>
          </tr>
        <%  } } %>
        </tbody>
      </table>
    </div>
  </div>
</div>

</body>
</html>
