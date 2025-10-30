package com.login;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
        
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String x=request.getParameter("page");
		String a="admin";
		String u="user";
		 if(x.equals(u))
		 {
			 response.sendRedirect("UserLogin.jsp");
		 }
		 if(x.equals(a))
		 {
			 response.sendRedirect("AdminLogin.jsp");
		 }
		
	}

}
