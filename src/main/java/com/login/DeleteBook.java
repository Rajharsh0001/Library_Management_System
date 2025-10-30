package com.login;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Statement;

import com.login.dbconfig.DbConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/DeleteBook")
public class DeleteBook extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest request ,HttpServletResponse response)throws ServletException,IOException
    {
    	int BID=Integer.parseInt(request.getParameter("BID"));
    	HttpSession session=request.getSession();
    	try
    	{
    		Connection con=DbConnect.getConnect();
    		Statement stmt = con.createStatement();  
    		String q="DELETE FROM BOOK WHERE BID="+BID;
    		int i=stmt.executeUpdate(q);
    		if(i>0)
    		{
    			session.setAttribute("msg","1 record deleted");
    		}
    		else
    		{
    			session.setAttribute("msg","ERROR!!");
    		}
    		response.sendRedirect("DeleteBook.jsp");
    	}
    	catch(Exception ee)
    	{
    		ee.printStackTrace();
    	}
    }
    
}
