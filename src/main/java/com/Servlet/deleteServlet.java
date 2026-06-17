package com.Servlet;

import java.io.IOException;

import jakarta.servlet.http.*;

import com.DAO.PostDAO;
import com.Db.DBConnect;
import com.mysql.cj.xdevapi.DbDoc;

public class deleteServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws IOException {
		Integer noteid=Integer.parseInt(request.getParameter("note_id"));
		PostDAO dao=new PostDAO(DBConnect.getConn());
		
		boolean f=dao.DeleteEmployee(noteid);
		HttpSession session=null;
		if(f)
		{
			session= request.getSession();
			session.setAttribute("updateMsg", "Employee Delete Successfully..");
			response.sendRedirect("showEmployee.jsp");
		}
		else
		{
			session=request.getSession();
			session.setAttribute("WrongMsg", "Something went wrong on server");
			response.sendRedirect("showEmployee.jsp");
		}
	}

}
