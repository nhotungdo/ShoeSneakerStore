package entity;

import java.math.BigDecimal;
import java.math.RoundingMode;

/** A server-side snapshot of one cart row, including its selected size. */
public final class CheckoutItem {
    private final int cartID, productID, sellerID, quantity;
    private final String name, image, color, size;
    private final BigDecimal unitPrice;

    public CheckoutItem(int cartID, int productID, int sellerID, int quantity,
            String name, String image, String color, String size, double price) {
        if (cartID <= 0 || productID <= 0 || sellerID <= 0 || quantity < 1 || quantity > 999
                || name == null || size == null || size.trim().isEmpty() || size.length() > 10
                || !Double.isFinite(price) || price < 0) {
            throw new IllegalArgumentException("Giỏ hàng có sản phẩm không còn khả dụng hoặc thông tin không hợp lệ.");
        }
        this.cartID = cartID;
        this.productID = productID;
        this.sellerID = sellerID;
        this.quantity = quantity;
        this.name = name;
        this.image = image;
        this.color = color;
        this.size = size;
        this.unitPrice = BigDecimal.valueOf(price).setScale(0, RoundingMode.HALF_UP);
    }

    public int getCartID() { return cartID; }
    public int getProductID() { return productID; }
    public int getSellerID() { return sellerID; }
    public int getQuantity() { return quantity; }
    public String getName() { return name; }
    public String getImage() { return image; }
    public String getColor() { return color; }
    public String getSize() { return size; }
    public BigDecimal getUnitPrice() { return unitPrice; }
    public BigDecimal getLineTotal() { return unitPrice.multiply(BigDecimal.valueOf(quantity)); }
}
