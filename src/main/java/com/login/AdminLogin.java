package com.login;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
     

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String uname=request.getParameter("uname");
		String pass=request.getParameter("pass");
		if(uname.equals("system") && pass.equals("21bcef54"))
		{
			HttpSession session=request.getSession();
			session.setAttribute("username",uname);
			response.sendRedirect("Admin.jsp");
		}
		else
		{
			response.sendRedirect("AdminLogin.jsp");
		}
	}

}
