<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String empName = request.getParameter("empName");
        String empId = request.getParameter("empId");
        String ctc = request.getParameter("ctc");
        double basic = 0.0;
        if (ctc != null && !ctc.isEmpty()) {
            try {
                double ctcValue = Double.parseDouble(ctc);
                basic = ctcValue * 0.5; // Assuming basic is 50% of CTC
            } catch (NumberFormatException e) {
                // Handle invalid CTC input
                basic = 0.0;
            }
        }
        double hra = basic * 0.2;
        double da = basic * 0.1;
        double gross = basic + hra + da;
        double tax = gross * 0.1;
        double net = gross - tax;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Payslip</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .payslip-container { width: 400px; margin: 40px auto; border: 1px solid #ccc; padding: 24px; border-radius: 8px; }
        .payslip-header { text-align: center; margin-bottom: 24px; }
        .payslip-table { width: 100%; border-collapse: collapse; }
        .payslip-table td { padding: 8px; }
        .payslip-table tr:nth-child(even) { background: #f9f9f9; }
        .netpay { font-weight: bold; color: #2e7d32; }
    </style>
</head>
<body>
<div class="payslip-container">
    <div class="payslip-header">
        <h2>Employee Payslip</h2>
        <p>Emp ID: <%= empId != null ? empId : "N/A" %></p>
    </div>
    <% if (empId == null || empName.isEmpty()) { %>
        <p style="color:red;">Payslip not found for the given Note ID.</p>
    <% } else { %>
    <table class="payslip-table">
        <tr>
            <td>Employee Name:</td>
            <td><%= empName %></td>
        </tr>

        <tr>
            <td>Basic Salary:</td>
            <td><%= String.format("%.2f", basic) %></td>
        </tr>
        <tr>
            <td>HRA:</td>
            <td><%= String.format("%.2f", hra) %></td>
        </tr>
        <tr>
            <td>DA:</td>
            <td><%= String.format("%.2f", da) %></td>
        </tr>
        <tr>
            <td>Gross:</td>
            <td><%= String.format("%.2f", gross) %></td>
        </tr>
        <tr>
            <td>Tax:</td>
            <td><%= String.format("%.2f", tax) %></td>
        </tr>
        <tr>
            <td class="netpay">Net Pay:</td>
            <td class="netpay"><%= String.format("%.2f", net) %></td>
        </tr>
    </table>
    <% } %>
</div>
</body>
</html>