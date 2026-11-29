package entity;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.List;

/** One calculation policy for cart, checkout preview and the committed invoice (whole VND). */
public final class CheckoutSummary {
    private final List<CheckoutItem> items;
    private final BigDecimal subtotal, vat, shippingFee, total;
    private final String fingerprint;

    public CheckoutSummary(List<CheckoutItem> items) {
        this.items = List.copyOf(items);
        this.subtotal = items.stream().map(CheckoutItem::getLineTotal).reduce(BigDecimal.ZERO, BigDecimal::add);
        this.vat = subtotal.multiply(new BigDecimal("0.10")).setScale(0, RoundingMode.HALF_UP);
        this.shippingFee = BigDecimal.ZERO;
        this.total = subtotal.add(vat).add(shippingFee);
        if (!Double.isFinite(total.doubleValue())) throw new IllegalArgumentException("Tổng giá trị đơn hàng không hợp lệ.");
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            for (CheckoutItem item : items) {
                String row = item.getCartID() + ":" + item.getProductID() + ":" + item.getSellerID()
                        + ":" + item.getQuantity() + ":" + item.getUnitPrice().toPlainString()
                        + ":" + item.getSize().length() + ":" + item.getSize() + "\n";
                digest.update(row.getBytes(StandardCharsets.UTF_8));
            }
            this.fingerprint = HexFormat.of().formatHex(digest.digest());
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException(ex);
        }
    }

    public List<CheckoutItem> getItems() { return items; }
    public BigDecimal getSubtotal() { return subtotal; }
    public BigDecimal getVat() { return vat; }
    public BigDecimal getShippingFee() { return shippingFee; }
    public BigDecimal getTotal() { return total; }
    public int getQuantity() { return items.stream().mapToInt(CheckoutItem::getQuantity).sum(); }
    public boolean isEmpty() { return items.isEmpty(); }
    public String getFingerprint() { return fingerprint; }
}
