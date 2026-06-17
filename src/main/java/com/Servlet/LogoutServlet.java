package com.Servlet;

import java.io.IOException;
import jakarta.servlet.http.*;

public class LogoutServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws IOException {
		try
		{
			HttpSession session=request.getSession();
			session.removeAttribute("userD");
			
			HttpSession session2=request.getSession();
			session.setAttribute("logoutMsg", "Logout Sucessfully..");
			response.sendRedirect("login.jsp");
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
			
	}

}
