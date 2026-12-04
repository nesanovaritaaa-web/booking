package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.Reservation;
import util.Store;

@WebServlet("/reservation")
public class ReservationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // =========================
        // DATA USER & INPUT FORM
        // =========================
        String user = (String) session.getAttribute("user");

        String visitDate = request.getParameter("date");
        String visitTime = request.getParameter("time");
        String animal = request.getParameter("animal");
        String notes = request.getParameter("notes");

        int pax = 1;
        try {
            pax = Integer.parseInt(request.getParameter("pax"));
        } catch (Exception ignored) {}

        // =========================
        // PRICING (punya kamu, dipertahankan)
        // =========================
        int base = 30000; // base per orang
        int extra = 0;

        if ("Capybara".equalsIgnoreCase(animal)) extra = 20000;
        else if ("Cats".equalsIgnoreCase(animal)) extra = 10000;
        else if ("Foxes".equalsIgnoreCase(animal)) extra = 25000;

        int total = (base + extra) * pax;

        // =========================
        // SIMPAN KE STORE (CRUD TANPA MYSQL)
        // =========================
        int id = Store.RES_ID++;

        Reservation r = new Reservation(
                id,
                user,
                visitDate,
                visitTime,
                animal,
                pax,
                notes,
                total,
                "PENDING"
        );

        Store.RESERVATIONS.add(r);

        // =========================
        // SIMPAN KE SESSION (FLOW KE TRANSACTION)
        // =========================
        session.setAttribute("r_id", id);
        session.setAttribute("r_total", total);

        response.sendRedirect("transaction.jsp");
    }
}
