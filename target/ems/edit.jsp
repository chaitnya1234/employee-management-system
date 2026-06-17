<%@page import="com.User.Post"%>
<%@page import="com.Db.DBConnect"%>
<%@page import="com.DAO.PostDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
UserDetails user1 = (UserDetails) session.getAttribute("userD");
if (user1 == null) {
    response.sendRedirect("login.jsp");
    session.setAttribute("login-error", "Please Login..");
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Notes</title>
<%@include file="all_component/allcss.jsp"%>
</head>
<body style="background-color: gray">
    <%
    Integer noteid = Integer.parseInt(request.getParameter("note_id"));
    PostDAO post = new PostDAO(DBConnect.getConn());
    Post p = post.getDataById(noteid);
    %>

    <div class="container-fluid">
        <%@include file="all_component/navbar.jsp"%>
        <h1 class="text-center">
            <font color="white" size=5>Edit Your Notes</font>
        </h1>

        <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <form action="EmployeeEditServlet" method="post">
                        <input type="hidden" value="<%=noteid%>" name="noteid">
                        <table class="table table-bordered">
                            <tr>
                                <td><font color="white">Enter Employee Id</font></td>
                                <td><input type="text" class="form-control" name="empid" required="required" value="<%=p.getEmpid()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee First Name</font></td>
                                <td><input type="text" class="form-control" name="empfirst" required="required" value="<%=p.getEmpfirst()%>"/></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Middle Name</font></td>
                                <td><input type="text" class="form-control" name="empmiddle" required="required" value="<%=p.getEmpmiddle()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Last Name</font></td>
                                <td><input type="text" class="form-control" name="emplast" required="required" value="<%=p.getEmplast()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Birth Date</font></td>
                                <td><input type="text" class="form-control" name="dob" required="required" value="<%=p.getDob()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Gender</font></td>
                                <td><input type="text" class="form-control" name="gender" required="required" value="<%=p.getGender()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Contact No</font></td>
                                <td><input type="text" class="form-control" name="contact" required="required" value="<%=p.getContact()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Address</font></td>
                                <td><input type="text" class="form-control" name="address" required="required" value="<%=p.getAddress()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Designation</font></td>
                                <td><input type="text" class="form-control" name="designation" required="required" value="<%=p.getDesignation()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Department</font></td>
                                <td><input type="text" class="form-control" name="department" required="required" value="<%=p.getDepartment()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Type</font></td>
                                <td><input type="text" class="form-control" name="employee_type" required="required" value="<%=p.getEmployee_type()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Start Date</font></td>
                                <td><input type="text" class="form-control" name="start_date" required="required" value="<%=p.getStart_date()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee End Date</font></td>
                                <td><input type="text" class="form-control" name="end_date" required="required" value="<%=p.getEnd_date()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Salary</font></td>
                                <td><input type="text" class="form-control" name="salary" required="required" value="<%=p.getSalary()%>" /></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Annual CTC</font></td>
                                <td><input type="text" class="form-control" name="ctc" required="required" value="<%=p.getCtc()%>" /></td>
                            </tr>
                        </table>
                        
                        <div class="container text-center">
                            <button type="submit" class="btn btn-primary">Update Notes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <%@include file="all_component/footer.jsp"%>
</body>
</html>
