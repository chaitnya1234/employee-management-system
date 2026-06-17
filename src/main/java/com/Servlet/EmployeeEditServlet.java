package com.Servlet;

import java.io.IOException;
import jakarta.servlet.http.*;

import com.DAO.PostDAO;
import com.Db.DBConnect;

public class EmployeeEditServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws IOException {

		try {
			Integer noteid = Integer.parseInt(request.getParameter("noteid"));
			String empid = request.getParameter("empid");
			String empfirst = request.getParameter("empfirst");
			String empmiddle = request.getParameter("empmiddle");
			String emplast = request.getParameter("emplast");
			String dob = request.getParameter("dob");
			String gender = request.getParameter("gender");
			String contact = request.getParameter("contact");
			String address = request.getParameter("address");
			String designation = request.getParameter("designation");
			String department = request.getParameter("department");
			String employee_type = request.getParameter("employee_type");
			String start_date = request.getParameter("start_date");
			String end_date = request.getParameter("end_date");
			String salary = request.getParameter("salary");
			String ctc = request.getParameter("ctc");

			PostDAO dao = new PostDAO(DBConnect.getConn());
			boolean f = dao.PostUpdate(noteid, empid, empfirst, empmiddle, emplast, dob, gender, contact, address,
					designation, department, employee_type, start_date, end_date, salary, ctc);

			if (f) {
				System.out.println("data update successfully");
				HttpSession session = request.getSession();
				session.setAttribute("updateMsg", "Employee Update Successfully");
				response.sendRedirect("showEmployee.jsp");
			} else {
				System.out.println("data not update");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

	}

}
