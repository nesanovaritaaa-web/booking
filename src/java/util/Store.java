package util;

import java.util.ArrayList;
import java.util.List;
import model.Reservation;
import model.Tx;

public class Store {
    public static final List<Reservation> RESERVATIONS = new ArrayList<>();
    public static final List<Tx> TRANSACTIONS = new ArrayList<>();
    public static int RES_ID = 1;

    public static Reservation findReservation(int id) {
        for (Reservation r : RESERVATIONS) {
            if (r.getId() == id) return r;
        }
        return null;
    }

    public static void deleteReservation(int id) {
        RESERVATIONS.removeIf(r -> r.getId() == id);
    }
}
