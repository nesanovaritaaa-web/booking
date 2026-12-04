<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  if (session.getAttribute("user") == null) {
    response.sendRedirect("login.jsp");
    return;
  }

  // Ambil animal dari query param (dari animal.jsp)
  String selectedAnimal = request.getParameter("animal");
  if (selectedAnimal == null) selectedAnimal = "";
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Animal Cafe - Reservation</title>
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

<div class="container py-5" style="max-width: 980px;">
  <h2 class="h-font fw-bold mb-1">Reservation</h2>
  <p class="text-cream-soft mb-4">Isi detail kunjungan. Setelah ini lanjut ke pembayaran.</p>

  <div class="card-glass overflow-hidden">
    <div class="row g-0">
      <div class="col-lg-5">
        <img src="<%= request.getContextPath() %>/assets/img/reservation.jpg"
             class="w-100 h-100" style="object-fit:cover; min-height:360px;" alt="reservation">
      </div>

      <div class="col-lg-7">
        <div class="p-4 p-md-5">
          <form action="<%= request.getContextPath() %>/reservation" method="post">
            <div class="row g-3">

              <div class="col-md-6">
                <label class="form-label text-cream-soft">Tanggal</label>
                <input type="date" name="date" class="form-control" required>
              </div>

              <div class="col-md-6">
                <label class="form-label text-cream-soft">Jam</label>
                <select name="time" class="form-select" required>
                  <option value="">Pilih jam</option>
                  <option>10:00</option>
                  <option>12:00</option>
                  <option>14:00</option>
                  <option>16:00</option>
                </select>
              </div>

              <div class="col-md-6">
                <label class="form-label text-cream-soft">Animal</label>
                <select name="animal" class="form-select" required>
                  <option value="">Pilih animal</option>

                  <option value="Capybara" <%= "Capybara".equalsIgnoreCase(selectedAnimal) ? "selected" : "" %>>
                    Capybara
                  </option>

                  <option value="Cats" <%= "Cats".equalsIgnoreCase(selectedAnimal) ? "selected" : "" %>>
                    Cats
                  </option>

                  <option value="Foxes" <%= "Foxes".equalsIgnoreCase(selectedAnimal) ? "selected" : "" %>>
                    Foxes
                  </option>
                </select>
              </div>

              <div class="col-md-6">
                <label class="form-label text-cream-soft">Jumlah orang</label>
                <input type="number" name="pax" min="1" max="10" class="form-control" required>
              </div>

              <div class="col-12">
                <label class="form-label text-cream-soft">Catatan (opsional)</label>
                <textarea name="notes" rows="3" class="form-control"
                          placeholder="contoh: alergi, request sesi tenang, dll"></textarea>
              </div>

              <div class="col-12 d-flex gap-2 flex-wrap mt-2">
                <button class="btn btn-brand" type="submit">Continue to Transaction</button>
                <a class="btn btn-ghost" href="<%= request.getContextPath() %>/animal.jsp">Back to Animals</a>
              </div>

              <div class="col-12">
                <hr class="soft my-3">
                <p class="text-cream-soft small mb-0">Harga dihitung otomatis di server.</p>
              </div>

            </div>
          </form>
        </div>
      </div>

    </div>
  </div>
</div>

</body>
</html>
