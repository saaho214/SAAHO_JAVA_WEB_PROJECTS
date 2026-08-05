package com.app.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.app.model.Order;

public class OrderDAO extends BaseDAO {


    public boolean processOrder(Order o) {

        String sqlOrder =
        "INSERT INTO ORDERS " +
        "(PRODUCT_ID, QUANTITY, UNIT_PRICE, TOTAL_PRICE, CUSTOMER_NAME, CUSTOMER_EMAIL, SHIPPING_ADDRESS, ORDER_STATUS) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";


        String sqlStock =
        "UPDATE PRODUCTS SET QUANTITY = QUANTITY - ? WHERE PRODUCT_ID = ?";


        try(Connection con = getConnection()) {

            con.setAutoCommit(false);


            try(
                PreparedStatement ps1 = con.prepareStatement(sqlOrder);
                PreparedStatement ps2 = con.prepareStatement(sqlStock)
            ){

                // insert order

                ps1.setInt(1, o.getProductId());
                ps1.setInt(2, o.getQuantity());
                ps1.setDouble(3, o.getUnit_price());
                ps1.setDouble(4, o.getTotalPrice());
                ps1.setString(5, o.getCustomerName());
                ps1.setString(6, o.getCustomerEmail());
                ps1.setString(7, o.getShippingAddress());
                ps1.setString(8, o.getOrderStatus());


                ps1.executeUpdate();



                // update product stock

                ps2.setInt(1, o.getQuantity());
                ps2.setInt(2, o.getProductId());

                ps2.executeUpdate();



                con.commit();

                return true;


            }catch(Exception e){

                con.rollback();
                e.printStackTrace();
            }


        }catch(Exception e){

            e.printStackTrace();
        }


        return false;
    }



    public List<Order> getAllOrders(){

        List<Order> list = new ArrayList<>();


        String sql =
        "SELECT ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE, TOTAL_PRICE, " +
        "CUSTOMER_NAME, CUSTOMER_EMAIL, SHIPPING_ADDRESS, ORDER_STATUS " +
        "FROM ORDERS";


        try(
            Connection con=getConnection();
            PreparedStatement ps=con.prepareStatement(sql);
            ResultSet rs=ps.executeQuery()
        ){


            while(rs.next()){


                Order o=new Order();


                o.setOrderId(
                    rs.getInt("ORDER_ID")
                );


                o.setProductId(
                    rs.getInt("PRODUCT_ID")
                );


                o.setQuantity(
                    rs.getInt("QUANTITY")
                );


                o.setUnit_price(
                		rs.getDouble("UNIT_PRICE")
                );


                o.setTotalPrice(
                    rs.getDouble("TOTAL_PRICE")
                );


                o.setCustomerName(
                    rs.getString("CUSTOMER_NAME")
                );


                o.setCustomerEmail(
                    rs.getString("CUSTOMER_EMAIL")
                );


                o.setShippingAddress(
                    rs.getString("SHIPPING_ADDRESS")
                );


                o.setOrderStatus(
                    rs.getString("ORDER_STATUS")
                );


                list.add(o);

            }


        }catch(Exception e){

            e.printStackTrace();
        }


        return list;
    }

}