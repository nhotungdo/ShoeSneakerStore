package entity;

public class InvoiceDetail {

    private int id;
    private int maHD;
    private int productID;
    private String productName;
    private String productImage;
    private int amount;
    private double price;
    private String size;

    public InvoiceDetail() {
    }

    public InvoiceDetail(int id, int maHD, int productID, String productName, String productImage, int amount, double price, String size) {
        this.id = id;
        this.maHD = maHD;
        this.productID = productID;
        this.productName = productName;
        this.productImage = productImage;
        this.amount = amount;
        this.price = price;
        this.size = size;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getMaHD() {
        return maHD;
    }

    public void setMaHD(int maHD) {
        this.maHD = maHD;
    }

    public int getProductID() {
        return productID;
    }

    public void setProductID(int productID) {
        this.productID = productID;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductImage() {
        return productImage;
    }

    public void setProductImage(String productImage) {
        this.productImage = productImage;
    }

    public int getAmount() {
        return amount;
    }

    public void setAmount(int amount) {
        this.amount = amount;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    @Override
    public String toString() {
        return "InvoiceDetail{" + "id=" + id + ", maHD=" + maHD + ", productID=" + productID + ", productName=" + productName + ", amount=" + amount + ", price=" + price + ", size=" + size + '}';
    }
}
