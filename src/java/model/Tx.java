package model;

public class Tx {
    private String txId;
    private int reservationId;
    private String user;
    private String paymentMethod;
    private String promo;
    private int amount;

    public Tx(String txId, int reservationId, String user,
              String paymentMethod, String promo, int amount) {
        this.txId = txId;
        this.reservationId = reservationId;
        this.user = user;
        this.paymentMethod = paymentMethod;
        this.promo = promo;
        this.amount = amount;
    }

    public String getTxId() { return txId; }
    public int getReservationId() { return reservationId; }
    public String getUser() { return user; }
    public String getPaymentMethod() { return paymentMethod; }
    public String getPromo() { return promo; }
    public int getAmount() { return amount; }
}
