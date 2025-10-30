package com.login;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.Statement;


import com.login.dbconfig.DbConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/MyBook")
public class MyBook extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest request ,HttpServletResponse response)throws ServletException,IOException
    {
    	HttpSession session=request.getSession();
    	response.setContentType("text/html");
    	PrintWriter out=response.getWriter();
    	String UNAME=(String) session.getAttribute("uname");
    	try
    	{
    		Connection con=DbConnect.getConnect();
    		Statement stmt = con.createStatement();  
    		PreparedStatement ps= con.prepareStatement("SELECT *FROM ISSUE WHERE UNAME= ?");
    		ps.setString(1,UNAME);
    		out.print("<table width=75% border=1>");
    		out.print("<caption>MY BOOK: </Caption>");
    		ResultSet rs=ps.executeQuery();
    		ResultSetMetaData rsmd=rs.getMetaData();
    		out.print("<tr>");
    		for(int i=1;i<=4;i++)
    		{
    			out.print("<th>"+rsmd.getColumnName(i)+"</th>");
    		}
    		out.print("<tr>");
    		while(rs.next())
    		{
    			out.print("<tr><td>"+rs.getInt(1)+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+rs.getString(4)+"</td></tr>");
    		}
    		out.print("<table>");
    	}
    	catch(Exception ee)
    	{
    		ee.printStackTrace();
    	}
    }
    
}