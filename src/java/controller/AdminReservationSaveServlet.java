/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import model.Reservation;
import util.Store;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/adminReservationSave")
public class AdminReservationSaveServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        String user = request.getParameter("user");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String animal = request.getParameter("animal");
        int pax = Integer.parseInt(request.getParameter("pax"));
        String notes = request.getParameter("notes");
        String status = request.getParameter("status");

        int total = pax * 50000; // sesuaikan kalau kamu punya pricing sendiri

        // UPDATE
        if (idStr != null && !idStr.trim().isEmpty()) {
            int id = Integer.parseInt(idStr);
            Reservation r = Store.findReservation(id);
            if (r != null) {
                r.setUser(user);
                r.setVisitDate(date);
                r.setVisitTime(time);
                r.setAnimal(animal);
                r.setPax(pax);
                r.setNotes(notes);
                r.setStatus(status);
                r.setTotal(total);
            }
        } 
        // CREATE
        else {
            int id = Store.RES_ID++;
            Reservation r = new Reservation(id, user, date, time, animal, pax, notes, total, status);
            Store.RESERVATIONS.add(r);
        }

        response.sendRedirect("admin.jsp");
    }
}
