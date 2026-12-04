<%-- 
    Document   : admin_reservation_form
    Created on : 21 Dec 2025, 20.29.13
    Author     : nesan
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Reservation, util.Store" %>
<%
  if (session.getAttribute("user") == null || !"admin".equals(session.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
  }

  String idParam = request.getParameter("id");
  Reservation r = null;
  if (idParam != null && !idParam.isEmpty()) {
    r = Store.findReservation(Integer.parseInt(idParam));
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Admin - <%= (r==null ? "New" : "Edit") %> Reservation</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body class="hero">

<nav class="navbar navbar-expand-lg navbar-dark fixed-top navbar-blur">
  <div class="container py-2">
    <a class="navbar-brand fw-bold text-cream" href="<%= request.getContextPath() %>/admin.jsp">
      <span class="brand-badge me-2">AC</span>
      <span class="h-font">Admin</span>
    </a>
  </div>
</nav>

<div class="container" style="padding-top:110px; padding-bottom:40px; max-width:900px;">
  <div class="card-glass p-4 p-md-5">
    <h2 class="h-font fw-bold mb-1"><%= (r==null ? "New Reservation" : "Edit Reservation") %></h2>
    <p class="text-cream-soft mb-4">Isi data, lalu simpan.</p>

    <form action="<%= request.getContextPath() %>/adminReservationSave" method="post">
      <input type="hidden" name="id" value="<%= (r==null ? "" : r.getId()) %>">

      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label text-cream-soft">Username</label>
          <input class="form-control" name="user" value="<%= (r==null ? "" : r.getUser()) %>" required>
        </div>

        <div class="col-md-3">
          <label class="form-label text-cream-soft">Date</label>
          <input class="form-control" type="date" name="date" value="<%= (r==null ? "" : r.getVisitDate()) %>" required>
        </div>

        <div class="col-md-3">
          <label class="form-label text-cream-soft">Time</label>
          <input class="form-control" name="time" placeholder="10:00" value="<%= (r==null ? "" : r.getVisitTime()) %>" required>
        </div>

        <div class="col-md-6">
          <label class="form-label text-cream-soft">Animal</label>
          <select class="form-select" name="animal" required>
            <%
              String a = (r==null? "" : r.getAnimal());
              String[] animals = {"Capybara","Cats","Foxes"};
              for (String opt : animals) {
            %>
              <option value="<%= opt %>" <%= opt.equals(a) ? "selected" : "" %>><%= opt %></option>
            <% } %>
          </select>
        </div>

        <div class="col-md-3">
          <label class="form-label text-cream-soft">Pax</label>
          <input class="form-control" type="number" name="pax" min="1" value="<%= (r==null ? "1" : r.getPax()) %>" required>
        </div>

        <div class="col-md-3">
          <label class="form-label text-cream-soft">Status</label>
          <select class="form-select" name="status">
            <option value="PENDING" <%= (r!=null && "PENDING".equals(r.getStatus())) ? "selected" : "" %>>PENDING</option>
            <option value="PAID" <%= (r!=null && "PAID".equals(r.getStatus())) ? "selected" : "" %>>PAID</option>
          </select>
        </div>

        <div class="col-12">
          <label class="form-label text-cream-soft">Notes</label>
          <input class="form-control" name="notes" value="<%= (r==null ? "" : r.getNotes()) %>">
        </div>
      </div>

      <div class="d-flex gap-2 mt-4">
        <button class="btn btn-brand" type="submit">Save</button>
        <a class="btn btn-ghost" href="<%= request.getContextPath() %>/admin.jsp">Back</a>
      </div>
    </form>
  </div>
</div>

</body>
</html>
