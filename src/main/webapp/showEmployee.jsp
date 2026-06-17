<%@page import="java.util.List"%>
<%@page import="java.lang.reflect.Array"%>
<%@page import="com.User.Post"%>
<%@page import="com.Db.DBConnect"%>
<%@page import="com.DAO.PostDAO"%>
<%@page import="com.User.UserDetails"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
UserDetails user3 = (UserDetails) session.getAttribute("userD");
if (user3 == null) {
    response.sendRedirect("login.jsp");
    session.setAttribute("login-error", "Please Login..");
}
%>
<%
if (user3 != null) {
    String userName = user3.getName();
    if (!userName.equals("admin")) {
        response.sendRedirect("login.jsp");
        session.setAttribute("login-error", "Please Login as Admin.." + userName);
    }
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Show Notes</title>
    <%@include file="all_component/allcss.jsp"%>
    <!-- FontAwesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        /* Page background and basic styling */
        body {
            background-color: #e0f7fa; /* Light background for better contrast */
            font-family: 'Arial', sans-serif;
            animation: fadeIn 1s ease-out;
            position: relative;
        }

        /* Fade-in animation for the body */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        /* Table styling */
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
            opacity: 0;
            animation: fadeInTable 1s ease-in-out forwards;
            border-radius: 10px;
            <%-- overflow: hidden; --%>
            <%-- table-layout: fixed; /* Ensures consistent column widths */ --%>
        }

        .row{
                overflow: auto; /* Allow scrolling for smaller screens */
            }

        @keyframes fadeInTable {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #00796b;
            font-size: 14px;
            word-wrap: break-word; /* Prevents text from overflowing */
        }

        th {
            background-color: #004d40;
            color: white;
            font-weight: bold;
        }

        td {
            background-color: #ffffff;
            color: #004d40;
        }

        /* Hover effect for table rows */
        tr:hover {
            background-color: #b2dfdb;
            transform: scale(1.02);
            transition: all 0.3s ease;
        }

        /* Button and icon styling */
        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.3s ease;
            margin: 5px;
        }

        .btn-danger {
            background-color: #d32f2f;
            color: white;
        }

        .btn-danger:hover {
            background-color: #b71c1c;
        }

        .btn-primary {
            background-color: #1976d2;
            color: white;
        }

        .btn-primary:hover {
            background-color: #1565c0;
        }

        /* Success and Error Alerts */
        .alert {
            margin-top: 20px;
            padding: 10px;
            border-radius: 5px;
            font-size: 16px;
        }

        .alert-success {
            background-color: #388e3c;
            color: white;
        }

        .alert-danger {
            background-color: #d32f2f;
            color: white;
        }

        /* Loading Overlay */
        .overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .spinner {
            border: 4px solid #f3f3f3;
            border-top: 4px solid #3498db;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            animation: spin 2s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* Responsive styling for smaller screens */
        @media (max-width: 768px) {
            table {
                width: 100%;
                display: block;
                overflow-x: auto;
                white-space: nowrap; /* Prevents wrapping of text */
            }

            th, td {
                font-size: 12px; /* Adjust font size for mobile */
                padding: 8px; /* Adjust padding for mobile */
            }

            .container {
                padding: 10px; /* Add padding for smaller screens */
            }

            .text-center {
                font-size: 16px; /* Adjust font size for smaller screens */
            }

            .btn {
                font-size: 12px; /* Adjust button font size */
            }

        }

    </style>
    <script>
        function exportTableToExcel(transactionsTable, filename = ''){
    var downloadLink;
    var dataType = 'application/vnd.ms-excel';
    var tableSelect = document.getElementById(transactionsTable);
    var tableHTML = tableSelect.outerHTML.replace(/ /g, '%20');
    
    // Specify file name
    filename = filename?filename+'.xls':'excel_data.xls';
    
    // Create download link element
    downloadLink = document.createElement("a");
    
    document.body.appendChild(downloadLink);
    
    if(navigator.msSaveOrOpenBlob){
        var blob = new Blob(['\ufeff', tableHTML], {
            type: dataType
        });
        navigator.msSaveOrOpenBlob( blob, filename);
    }else{
        // Create a link to the file
        downloadLink.href = 'data:' + dataType + ', ' + tableHTML;
    
        // Setting the file name
        downloadLink.download = filename;
        
        //triggering the function
        downloadLink.click();
    }
}
    </script>
</head>
<body>
    <%@include file="all_component/navbar.jsp"%>

    <% String department = request.getParameter("department") != null ? request.getParameter("department") : "All Departments"; %>

    <!-- Success and Error Alerts -->
    <% String updateMsg = (String) session.getAttribute("updateMsg");
    if (updateMsg != null) { %>
    <div class="alert alert-success" role="alert"><%= updateMsg %></div>
    <% session.removeAttribute("updateMsg"); } %>

    <% String WrongMsg = (String) session.getAttribute("WrongMsg");
    if (WrongMsg != null) { %>
    <div class="alert alert-danger" role="alert"><%= WrongMsg %></div>
    <% session.removeAttribute("WrongMsg"); } %>

    <!-- Loading Overlay -->
    <div class="overlay">
        <div class="spinner"></div>
    </div>

    <div class="container">
        <h2 class="text-center text-white mb-4">
            <font size="5">All Employees</font>
        </h2>
        <%-- dropdown department wise filter --%>
        <div class="row mb-4">
            <div class="col-md-12 text-center">
                <form action="showEmployee.jsp" method="post">
                    <select value="" name="department" class="form-control" style="width: 200px; display: inline-block;">
                        <option style="background-color: gray" disabled selected value="<%= department %>"><%= "Selected: " + department %></option>
                        <option value="All Departments">All Departments</option>
                        <% PostDAO obj = new PostDAO(DBConnect.getConn());
                        List<Post> departments = obj.getDepartments(); %>
                        <% for (Post dept : departments) { %>
                        <option value="<%= dept.getDepartment() %>"><%= dept.getDepartment() %></option>
                        <% } %>
                    </select>
                    <button type="submit" class="btn btn-primary">Filter</button>
                </form>
            </div>
        </div>
        <%-- End of dropdown department wise filter --%>
        <div class="generateExcelFile">
                <button onclick="exportTableToExcel('employeeTable', 'EmployeeData')" class="btn btn-primary">
                    <i class="fa fa-download"></i> Export Employee Data
                </button>
            </div>
        <div class="row">
            <div class="col-md-12">
                <%
                if (user3 != null) {
                    PostDAO ob = new PostDAO(DBConnect.getConn());
                    List<Post> post = null;
                    if (department.equals("All Departments")) {
                        post = ob.getData(user3.getId(), "All Departments");
                    } else {
                        post = ob.getData(user3.getId(), department);
                    }
                %>
                <table id="employeeTable">
                    <thead>
                        <tr>
                            <th>First Name</th>
                            <th>Middle Name</th>
                            <th>Last Name</th>
                            <th>Date of Birth</th>
                            <th>Gender</th>
                            <th>Contact</th>
                            <th>Address</th>
                            <th>Designation</th>
                            <th>Department</th>
                            <th>Employee Type</th>
                            <th>Joining Date</th>
                            <th>End Date</th>
                            <th>Salary</th>
                            <th>Annual CTC</th>
                            <th>Pan Card</th>
                            <th>Aadhar Card</th>
                            <th>Experience Certificate</th>
                            <th>10th Certificate</th>
                            <th>12th Certificate</th>
                            <th>Payslip</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Post po : post) { %>
                        <tr>
                            <td><%= po.getEmpfirst() %></td>
                            <td><%= po.getEmpmiddle() %></td>
                            <td><%= po.getEmplast() %></td>
                            <td><%= po.getDob() %></td>
                            <td><%= po.getGender() %></td>
                            <td><%= po.getContact() %></td>
                            <td><%= po.getAddress() %></td>
                            <td><%= po.getDesignation() %></td>
                            <td><%= po.getDepartment() %></td>
                            <td><%= po.getEmployee_type() %></td>
                            <td><%= po.getStart_date() %></td>
                            <td><%= po.getEnd_date() %></td>
                            <td><%= po.getSalary() %></td>
                            <td><%= po.getCtc() %></td>
                            <td>
                                <a href="download?file=pan&id=<%= po.getId() %>" class="btn btn-success">
                                    <i class="fas fa-download"></i> <!-- Download icon for download -->
                                </a>
                            </td>
                            <td>
                                <a href="download?file=aadhar&id=<%= po.getId() %>" class="btn btn-success">
                                    <i class="fas fa-download"></i> <!-- Download icon for download -->
                                </a>
                            </td>
                            <td>
                                <a href="download?file=experience&id=<%= po.getId() %>" class="btn btn-success">
                                    <i class="fas fa-download"></i> <!-- Download icon for download -->
                                </a>
                            </td>
                            <td>
                                <a href="download?file=10th&id=<%= po.getId() %>" class="btn btn-success">
                                    <i class="fas fa-download"></i> <!-- Download icon for download -->
                                </a>
                            </td>
                            <td>
                                <a href="download?file=12th&id=<%= po.getId() %>" class="btn btn-success">
                                    <i class="fas fa-download"></i> <!-- Download icon for download -->
                                </a>
                            </td>
                            <td>
                                <a href="payslip.jsp?empId=<%= po.getEmpid() %>&empName=<%= po.getEmpfirst() %>&ctc=<%= po.getCtc() %>" class="btn btn-success">
                                    <i class="fas fa-file-invoice"></i> <!-- Invoice icon for payslip -->
                                </a>
                            </td>
                            <td>
                                <a href="deleteServlet?note_id=<%= po.getId() %>" class="btn btn-danger">
                                    <i class="fas fa-trash"></i> <!-- Trash icon for delete -->
                                </a>
                                <a href="edit.jsp?note_id=<%= po.getId() %>" class="btn btn-primary">
                                    <i class="fas fa-pencil-alt"></i> <!-- Pencil icon for edit -->
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } %>
            </div>
        </div>
    </div>

    <!-- JavaScript to toggle overlay visibility -->
    <script>
        window.onload = function() {
            document.querySelector('.overlay').style.display = 'none'; // Hide overlay once page loads
        }
    </script>
</body>
</html>
