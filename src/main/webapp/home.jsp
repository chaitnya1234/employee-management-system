<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%
UserDetails user2 = (UserDetails) session.getAttribute("userD");
if (user2 == null) {
	response.sendRedirect("login.jsp");
	session.setAttribute("login-error", "Please Login..");
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Home</title>
<%@include file="all_component/allcss.jsp" %>
</head>
<body style="background-color:black">
	<div class="container-fluid">
		<%@include file="all_component/navbar.jsp"%>
		<div class="card py-5">
			<div class="card-body text-center">
				<img alt=" " src="img/paper.jpg" class="img-fluid mx-auto"
					style="max-width: 350px;">
				<h1>START YOUR TEAMMASTER SYSTEM....</h1>
				<a href="addEmployee.jsp" class="btn btn-outline-primary">Start
					Here</a>
			</div>
		</div>
	</div>
	<%@include file="all_component/footer.jsp"%>

</body>
</html>