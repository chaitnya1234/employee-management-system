package com.Servlet;

import java.io.IOException;
import java.io.InputStream;
import java.rmi.ServerException;
import java.sql.Date;

import jakarta.servlet.http.*;

import jakarta.servlet.annotation.MultipartConfig;

import com.DAO.PostDAO;
import com.Db.DBConnect;

@MultipartConfig
public class AddEmployeeServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws IOException, ServerException {
				try{

		int uid = Integer.parseInt(request.getParameter("uid"));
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
		
		InputStream pan_card_part = request.getPart("pan_card").getInputStream();
		InputStream aadhar_card_part = request.getPart("aadhar_card").getInputStream();
		InputStream experience_cert_part = request.getPart("experience_certificate").getInputStream();
		InputStream certificate_10_part = request.getPart("10_certifiate").getInputStream();
		InputStream certificate_12_part = request.getPart("12_certifiate").getInputStream();

		if (pan_card_part != null) {
			System.out.println("File found and size is: " + pan_card_part.available() + " bytes");
		} else {
			System.out.println("File not found or empty");
		}	

		if (aadhar_card_part != null) {
			System.out.println("File found and size is: " + aadhar_card_part.available() + " bytes");
		} else {
			System.out.println("File not found or empty");
		}

		if (experience_cert_part != null) {
			System.out.println("File found and size is: " + experience_cert_part.available() + " bytes");
		} else {
			System.out.println("File not found or empty");
		}

		if (certificate_10_part != null) {
			System.out.println("File found and size is: " + certificate_10_part.available() + " bytes");
		} else {
			System.out.println("File not found or empty");
		}

		if (certificate_12_part != null) {
			System.out.println("File found and size is: " + certificate_12_part.available() + " bytes");
		} else {
			System.out.println("File not found or empty");
		}

		PostDAO dao = new PostDAO(DBConnect.getConn());
		boolean f = dao.AddEmployee(empid, empfirst, empmiddle, emplast, dob, gender, contact, address, designation,
				department, employee_type, start_date, end_date, salary, ctc, uid, 
				pan_card_part, aadhar_card_part, experience_cert_part, certificate_10_part, certificate_12_part);
		if (f) {
			response.sendRedirect("showEmployee.jsp");
		} else {
			System.out.println("data not Inserted");
		}

	} catch (Exception e) {
		e.printStackTrace();
	}

	}

}
