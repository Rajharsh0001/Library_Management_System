package com.login;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
//import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;

import com.login.dbconfig.DbConnect;
@WebServlet("/addIssue")
public class addIssue extends HttpServlet {

	/**
	 * 
	 */
	
	private static final long serialVersionUID = 1L;
	protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException
	{
		int BID=Integer.parseInt(request.getParameter("BID"));
		String UNAME=request.getParameter("UNAME");
		String ISSUE_DATE=request.getParameter("ISSUE_DATE");
	    String RETURN_DATE=request.getParameter("RETURN_DATE");
		HttpSession session=request.getSession();
		try
		{
			Connection con = DbConnect.getConnect();
			Statement smt = con.createStatement();
			String qry="INSERT INTO ISSUE VALUES("+BID+", '"+UNAME+"', '"+ISSUE_DATE+"', '"+RETURN_DATE+"')";
			System.out.println(qry);
			int i=smt.executeUpdate(qry);
			if(i>0)
			{
				session.setAttribute("msg","1 record inserted");
			
			}
			else
			{
				session.setAttribute("msg","ERROR!!");
			}
			response.sendRedirect("addIssue.jsp");
		}
		catch(Exception ee)
		{
			ee.printStackTrace();
		}
	}

}
