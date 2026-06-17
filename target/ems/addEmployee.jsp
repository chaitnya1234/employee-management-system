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
<title>Add Notes</title>
<%@include file="all_component/allcss.jsp"%>
</head>
<body style="background-color:gray">
    <div class="container-fluid">
        <%@include file="all_component/navbar.jsp"%>
        <h1 class="text-center"><font color="white" size=5>Add New Employee</font></h1>
        <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <form action="AddEmployeeServlet" method="post" enctype="multipart/form-data">
                        <div class="form-group">
                            <%
                            UserDetails us = (UserDetails) session.getAttribute("userD");
                            if (us != null) {
                            %>
                            <input type="hidden" value="<%=us.getId()%>" name="uid">
                            <%
                            }
                            %>
                        </div>

                        <table class="table table-bordered">
                            <tr>
                                <td><font color="white">Enter Employee Id</font></td>
                                <td><input type="text" class="form-control" name="empid" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee First Name</font></td>
                                <td><input type="text" class="form-control" name="empfirst" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Middle Name</font></td>
                                <td><input type="text" class="form-control" name="empmiddle" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Last Name</font></td>
                                <td><input type="text" class="form-control" name="emplast" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Birth Date</font></td>
                                <td><input type="text" class="form-control" name="dob" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Gender</font></td>
                                <td>
                                    <select class="form-control" name="gender" required="required">
                                        <option value="">Select Gender</option>
                                        <option value="Male">Male</option>
                                        <option value="Female">Female</option>
                                        <option value="Other">Other</option>
                                    </select>
                                </td>   
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Contact No</font></td>
                                <td><input type="text" class="form-control" name="contact" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Address</font></td>
                                <td><input type="text" class="form-control" name="address" required="required"></td>
                            </tr>
                            <tr>
                                <%-- add dropdown for designation --%>
                                <td><font color="white">Enter Employee Designation</font></td>
                                <td>
                                    <select class="form-control" name="designation" required="required">
                                        <option value="">Select Designation</option>
                                        <option value="Professor">Professor</option>
                                        <option value="Associate Professor">Associate Professor</option>
                                        <option value="Assistant Professor">Assistant Professor</option>
                                        <option value="TPO">TPO</option>
                                        <option value="OS">OS</option>
                                        <option value="Junior Clerk">Junior Clerk</option>
                                        <option value="Assistant">Assistant</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Department</font></td>
                                <td>
                                    <select class="form-control" name="department" required="required">
                                        <option value="">Select Department</option>
                                        <option value="Computer Science">Computer Science</option>
                                        <option value="Information Technology">Information Technology</option>
                                        <option value="Electronics and Telecommunication">Electronics and Telecommunication</option>
                                        <option value="Mechanical Engineering">Mechanical Engineering</option>
                                        <option value="Civil Engineering">Civil Engineering</option>
                                        <option value="Electrical Engineering">Electrical Engineering</option>
                                        <option value="Artificial Intelligence and Data Science">Artificial Intelligence and Data Science</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Employee Type</font></td>
                                <td>
                                    <select class="form-control" name="employee_type" required="required">
                                        <option value="">Select Employee Type</option>
                                        <option value="Teaching">Contractor</option>
                                        <option value="Non Teaching">Probation</option>
                                        <option value="Contractor">Permanent</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Start Date</font></td>
                                <td><input type="text" class="form-control" name="start_date" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee End Date</font></td>
                                <td><input type="text" class="form-control" name="end_date" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Salary</font></td>
                                <td><input type="text" class="form-control" name="salary" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Enter Employee Annual CTC</font></td>
                                <td><input type="text" class="form-control" name="ctc" required="required"></td>
                            </tr>
                            <%-- Add doption for file input for pan card, addhar card, and any other certificates --%>
                            <tr>
                                <td><font color="white">Upload PAN Card</font></td>
                                <td><input type="file" class="form-control" name="pan_card" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Upload Aadhar Card</font></td>
                                <td><input type="file" class="form-control" name="aadhar_card" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Upload Experience Certificate</font></td>
                                <td><input type="file" class="form-control" name="experience_certificate" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Upload 10th Certificate</font></td>
                                <td><input type="file" class="form-control" name="10_certifiate" required="required"></td>
                            </tr>
                            <tr>
                                <td><font color="white">Upload 12th Certificate</font></td>
                                <td><input type="file" class="form-control" name="12_certifiate" required="required"></td>
                            </tr>
                        </table>
                        <div class="container text-center">
                            <button type="submit" class="btn btn-primary">Add Employee</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
