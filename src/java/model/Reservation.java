package model;

public class Reservation {
    private int id;
    private String user;
    private String visitDate;
    private String visitTime;
    private String animal;
    private int pax;
    private String notes;
    private int total;
    private String status; // PENDING / PAID

    public Reservation(int id, String user, String visitDate, String visitTime,
                       String animal, int pax, String notes, int total, String status) {
        this.id = id;
        this.user = user;
        this.visitDate = visitDate;
        this.visitTime = visitTime;
        this.animal = animal;
        this.pax = pax;
        this.notes = notes;
        this.total = total;
        this.status = status;
    }

    public int getId() { return id; }
    public String getUser() { return user; }
    public String getVisitDate() { return visitDate; }
    public String getVisitTime() { return visitTime; }
    public String getAnimal() { return animal; }
    public int getPax() { return pax; }
    public String getNotes() { return notes; }
    public int getTotal() { return total; }
    public String getStatus() { return status; }

    public void setUser(String user) { this.user = user; }
    public void setVisitDate(String visitDate) { this.visitDate = visitDate; }
    public void setVisitTime(String visitTime) { this.visitTime = visitTime; }
    public void setAnimal(String animal) { this.animal = animal; }
    public void setPax(int pax) { this.pax = pax; }
    public void setNotes(String notes) { this.notes = notes; }
    public void setTotal(int total) { this.total = total; }
    public void setStatus(String status) { this.status = status; }
}
