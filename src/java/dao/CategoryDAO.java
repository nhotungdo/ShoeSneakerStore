package dao;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import context.DBContext;
import entity.Account;
import entity.Cart;
import entity.Category;
import entity.Invoice;
import entity.InvoiceDetail;
import entity.Product;
import entity.ProductWithCategory;
import entity.QuantitySold;
import entity.Review;
import entity.Supplier;
import entity.TotalSalesSpending;

public class CategoryDAO extends DaoSupport {

    public List<Category> getAllCategory() {
        List<Category> list = new ArrayList<>();
        String query = "select * from Category";
        try (Connection connection = new DBContext().getConnection()) {
            if (connection == null) return list;
            try (PreparedStatement statement = connection.prepareStatement(query);
                    ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    list.add(new Category(rs.getInt(1), rs.getString(2)));
                }
            }
        } catch (Exception e) {
            java.util.logging.Logger.getLogger(CategoryDAO.class.getName()).log(java.util.logging.Level.WARNING, "Khong tai duoc danh muc", e);
        }
        return list;
    }

//
}
