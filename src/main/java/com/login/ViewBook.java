package com.login;

import java.sql.Connection;

import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.ArrayList;

import com.login.dbconfig.DbConnect;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.*;
@WebServlet("/ViewBook")
public class ViewBook extends HttpServlet {
	 /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException
	{
		try{
			Connection con = DbConnect.getConnect();
			Statement st=con.createStatement();
			ResultSet rs=st.executeQuery("SELECT *FROM book");
			ArrayList<String[]> book= new ArrayList<String[]>();
			while(rs.next())
			{
				String[] bookView=
				{
						Integer.toString(rs.getInt("BID")),
						rs.getString("BNAME"),
						rs.getString("GENRE"),
						Integer.toString(rs.getInt("PRICE")),
				};
				book.add(bookView);
			}
			request.setAttribute("book",book);
			RequestDispatcher rd=request.getRequestDispatcher("ViewBook.jsp");
			rd.forward(request,response);
		}
		catch(Exception ee)
		{
			ee.printStackTrace();
		}
	}
}