package com.app.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.app.dao.ProductDAO;
import com.app.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/products")
public class ProductServlet extends HttpServlet{

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws  ServletException , IOException{
        
		try {
			ProductDAO dao = new ProductDAO();
        List<Product> list = dao.getAllProducts();

        request.setAttribute("products", list);

        request.getRequestDispatcher("products-list.jsp").forward(request, response);
		} catch (SQLException e) {
			e.printStackTrace();
		}
        
     
    }
}