package entity;

import java.util.Date;

public class Invoice {

    private int maHD;
    private int accountID;
    private double total;
    Date date;
    private String receiverName;
    private String receiverPhone;
    private String receiverEmail;
    private String shippingAddress;

    public Invoice() {
    }

    public Invoice(int maHD, int accountID, double total, Date date) {
        this.maHD = maHD;
        this.accountID = accountID;
        this.total = total;
        this.date = date;
    }

    public Invoice(int maHD, int accountID, double total, Date date,
            String receiverName, String receiverPhone, String receiverEmail, String shippingAddress) {
        this(maHD, accountID, total, date);
        this.receiverName = receiverName;
        this.receiverPhone = receiverPhone;
        this.receiverEmail = receiverEmail;
        this.shippingAddress = shippingAddress;
    }

    public int getMaHD() {
        return maHD;
    }

    public void setMaHD(int maHD) {
        this.maHD = maHD;
    }

    public int getAccountID() {
        return accountID;
    }

    public void setAccountID(int accountID) {
        this.accountID = accountID;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

    public String getReceiverName() {
        return receiverName;
    }

    public void setReceiverName(String receiverName) {
        this.receiverName = receiverName;
    }

    public String getReceiverPhone() {
        return receiverPhone;
    }

    public void setReceiverPhone(String receiverPhone) {
        this.receiverPhone = receiverPhone;
    }

    public String getReceiverEmail() {
        return receiverEmail;
    }

    public void setReceiverEmail(String receiverEmail) {
        this.receiverEmail = receiverEmail;
    }

    public String getShippingAddress() {
        return shippingAddress;
    }

    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }

    @Override
    public String toString() {
        return "Invoice{" + "maHD=" + maHD + ", accountID=" + accountID + ", total=" + total + ", date=" + date + '}';
    }

    
}
