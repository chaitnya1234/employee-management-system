package com.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

import jakarta.servlet.http.*;

import com.DAO.UserDAO;
import com.Db.DBConnect;
import com.User.UserDetails;

public class UserServlet extends HttpServlet {

	@Override
	public void doPost(HttpServletRequest request,HttpServletResponse response)throws IOException 
	{
		String name=request.getParameter("fname");
		String email=request.getParameter("uemail");
		String password=request.getParameter("upassword");
		
		UserDetails us=new UserDetails();
		us.setName(name);
		us.setEmail(email);
		us.setPassword(password);
		
		UserDAO dao=new UserDAO(DBConnect.getConn());
		HttpSession session;
		if(!dao.isDaoReady()){
			session=request.getSession();
			session.setAttribute("failed-msg", "Something Dao Wrong On Server");
			response.sendRedirect("register.jsp");
		}
		boolean f= dao.addUser(us);
		if(f)
		{
			session=request.getSession();
			session.setAttribute("reg-sucess", "Registration Sucessfully..");
			response.sendRedirect("register.jsp");
		}
		else
		{
			session=request.getSession();
			session.setAttribute("failed-msg", "Something Want Wrong On Server");
			response.sendRedirect("register.jsp");
		}
	}
	

}
