	package com.app.controller;
	
	import java.io.IOException;
	import java.sql.SQLException;
	
	import com.app.dao.ProductDAO;
	import com.app.model.Product;
	
	import jakarta.servlet.ServletException;
	import jakarta.servlet.annotation.WebServlet;
	import jakarta.servlet.http.HttpServlet;
	import jakarta.servlet.http.HttpServletRequest;
	import jakarta.servlet.http.HttpServletResponse;
	
	@WebServlet("/addProduct")
	public class AddProductServlet extends HttpServlet {
		
		private static final long serialVersionUID = 1L;
	
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        
			// Inside doPost...
			Product p = new Product();
			p.setSku(request.getParameter("sku")); // Use setter instead of direct access
			p.setName(request.getParameter("name"));

			// Use a helper to prevent crashes if strings are empty
			p.setDiscountPercent(Integer.parseInt(request.getParameter("DISCOUNT_PERCENT")));
			p.setPrice(Double.parseDouble(request.getParameter("price")));
			p.setQuantity(Integer.parseInt(request.getParameter("stock")));
			p.setMinstocklevel(Integer.parseInt(request.getParameter("MIN_STOCK_LEVEL")));

			p.setCategory(request.getParameter("CATEGORY"));
			p.setBrand(request.getParameter("BRAND"));
			p.setSupplierEmail(request.getParameter("SUPPLIER_BRAND"));
			p.setDescription(request.getParameter("DESCRIPTION"));
	        
	        
	        ProductDAO dao = new ProductDAO();
			try {
				dao.addProduct(p);
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			response.sendRedirect("products"); 
			
			
	
	        
	    }
	}