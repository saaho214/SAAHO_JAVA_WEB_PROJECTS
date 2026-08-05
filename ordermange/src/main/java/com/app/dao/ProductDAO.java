package com.app.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.app.model.Product;

public class ProductDAO extends BaseDAO {

	public void addProduct(Product p) throws SQLException {
	    // 1. List all 10 columns
	    String sql = "INSERT INTO PRODUCTS (DISCOUNT_PERCENT, QUANTITY, MIN_STOCK_LEVEL, SKU, NAME, CATEGORY, BRAND, SUPPLIER_BRAND, PRICE, DESCRIPTION) "
	               + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

	    try (Connection con = getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {
	        
	        // 2. Set parameters in the EXACT order of the SQL string above
	        ps.setInt(1, p.getDiscountPercent());
	        ps.setInt(2, p.getQuantity());
	        ps.setInt(3, p.getMinstocklevel());
	        ps.setString(4, p.getSku());
	        ps.setString(5, p.getName());
	        ps.setString(6, p.getCategory());
	        ps.setString(7, p.getBrand());
	        ps.setString(8, p.getSupplierEmail());
	        ps.setDouble(9, p.getPrice());
	        ps.setString(10, p.getDescription());

	        ps.executeUpdate();
	    }
	}
	

	
	public List<Product> getAllProducts() throws SQLException{
		List <Product> list = new ArrayList<>();
		String sql = "SELECT * FROM PRODUCTS";
		try(Connection con = getConnection();
				Statement st = con.createStatement();
				ResultSet rs = st.executeQuery(sql)){
			while(rs.next()) {
			    Product p = new Product();
			    p.setId(rs.getInt("PRODUCT_ID"));
			    p.setName(rs.getString("NAME"));
			    p.setPrice(rs.getDouble("PRICE"));
			    p.setQuantity(rs.getInt("QUANTITY"));
			    p.setSku(rs.getString("SKU"));
			    p.setBrand(rs.getString("BRAND"));
			    p.setDescription(rs.getString("DESCRIPTION"));
			    p.setDiscountPercent(rs.getInt("DISCOUNT_PERCENT"));
			    p.setMinstocklevel(rs.getInt("MIN_STOCK_LEVEL"));
			    p.setCategory(rs.getString("CATEGORY")); 
			    p.setSupplierEmail(rs.getString("SUPPLIER_BRAND")); 
			    
			    list.add(p);
			}
	}
		return list;
	}
}
