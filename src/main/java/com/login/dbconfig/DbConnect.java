package com.login.dbconfig;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnect {
	public static Connection getConnect() {
		Connection con = null;
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "21bcef54");
		} catch (Exception ee) {
			ee.printStackTrace();
		}
		return con;
	}
}