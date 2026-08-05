package com.app.controller;


import java.io.IOException;

import com.app.dao.OrderDAO;
import com.app.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


@WebServlet("/orders")
public class OrderServlet extends HttpServlet {


private static final long serialVersionUID = 1L;



protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {


    OrderDAO dao=new OrderDAO();


    request.setAttribute(
        "orders",
        dao.getAllOrders()
    );


    request.getRequestDispatcher(
        "orders-list.jsp"
    ).forward(request,response);

}




protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {


try{


    Order o=new Order();


    o.setProductId(
        Integer.parseInt(
            request.getParameter("productId")
        )
    );


    o.setQuantity(
        Integer.parseInt(
            request.getParameter("qty")
        )
    );



    o.setUnit_price(
    	    (int) Double.parseDouble(
    	        request.getParameter("unitPrice")
    	    )
    	);



    o.setTotalPrice(
        Double.parseDouble(
            request.getParameter("totalPrice")
        )
    );



    o.setCustomerName(
        request.getParameter("customerName")
    );



    o.setCustomerEmail(
        request.getParameter("email")
    );



    o.setShippingAddress(
        request.getParameter("address")
    );



    o.setOrderStatus("Pending");



    OrderDAO dao=new OrderDAO();



    if(dao.processOrder(o)){


        response.sendRedirect(
            request.getContextPath()+"/orders"
        );


    }else{


        response.sendRedirect(
            "products?error=failed"
        );

    }



}catch(Exception e){


    e.printStackTrace();


    response.sendRedirect(
        "products?error=invalid"
    );

}

}


}