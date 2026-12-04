package controller;

import java.io.IOException;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.Tx;
import model.Reservation;
import util.Store;

@WebServlet("/transaction")
public class TransactionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Integer rid = (Integer) session.getAttribute("r_id");
        Integer totalObj = (Integer) session.getAttribute("r_total");
        if (rid == null || totalObj == null) {
            response.sendRedirect("reservation.jsp");
            return;
        }

        String user = (String) session.getAttribute("user");
        String paymentMethod = request.getParameter("paymentMethod");
        String promo = request.getParameter("promo");

        int total = totalObj;

        // Promo demo
        if (promo != null && "ANIMAL10".equalsIgnoreCase(promo.trim())) {
            total = (int) Math.round(total * 0.90);
        }

        String txId = "TX-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        // Simpan transaksi ke Store (buat admin_transactions.jsp)
        Store.TRANSACTIONS.add(new Tx(txId, rid, user, paymentMethod, promo, total));

        // Update status reservation jadi PAID
        Reservation r = Store.findReservation(rid);
        if (r != null) {
            r.setStatus("PAID");
            r.setTotal(total); // biar total setelah promo ikut ke data reservation (optional tapi bagus)
        }

        // Kirim data untuk succes.jsp
        // (aku set dua versi: tx_* dan trx_* supaya aman kalau JSP kamu masih pakai yang lama)
        session.setAttribute("tx_id", txId);
        session.setAttribute("tx_payment", paymentMethod);
        session.setAttribute("tx_total", total);

        session.setAttribute("trx_id", txId);
        session.setAttribute("trx_payment", paymentMethod);
        session.setAttribute("trx_total", total);

        response.sendRedirect("succes.jsp");
    }
}
