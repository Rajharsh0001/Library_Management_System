package com.login;

import java.sql.Connection;

import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.ArrayList;

import com.login.dbconfig.DbConnect;
import java.util.Date;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.*;
@WebServlet("/Issue")
public class Issue extends HttpServlet {
	 /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException
	{
		try{
			Connection con = DbConnect.getConnect();
			Statement st=con.createStatement();
			ResultSet rs=st.executeQuery("SELECT *FROM issue");
			ArrayList<String[]> issue= new ArrayList<String[]>();
			while(rs.next())
			{
				String[] issuebook=
				{
						Integer.toString(rs.getInt("BID")),
						rs.getString("UNAME"),
						rs.getString("ISSUE_DATE"),
						rs.getString("RETURN_DATE"),
						rs.getString("STATUS"),
				};
				issue.add(issuebook);
			}
			request.setAttribute("issue",issue);
			RequestDispatcher rd=request.getRequestDispatcher("Issue.jsp");
			rd.forward(request,response);
		}
		catch(Exception ee)
		{
			ee.printStackTrace();
		}
	}
}
