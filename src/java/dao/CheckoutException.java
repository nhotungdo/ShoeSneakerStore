package dao;

import java.sql.SQLException;

/** A cart problem that can be explained to the customer without exposing a database error. */
public final class CheckoutException extends SQLException {
    public CheckoutException(String message) { super(message); }
}
