package com.app.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class BaseDAO {

	
	protected Connection getConnection() {
		Connection connection = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/practice","root","Saaho");
		}catch(Exception e){
			e.printStackTrace();
		}
		return connection;
	}
}
