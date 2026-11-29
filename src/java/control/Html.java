package control;

/** Escaping for text and quoted attributes in HTML fragments returned by AJAX. */
final class Html {
    private Html() { }

    /** Display VND without fractional dong; create a formatter per call for servlet safety. */
    static String money(double value) {
        java.text.NumberFormat format = java.text.NumberFormat.getNumberInstance(
                java.util.Locale.forLanguageTag("vi-VN"));
        format.setMaximumFractionDigits(0);
        return format.format(value) + "đ";
    }

    static String escape(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }
}
