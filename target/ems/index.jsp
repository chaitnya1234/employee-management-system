<%@page import="com.Db.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
		<%
UserDetails user3 = (UserDetails) session.getAttribute("userD");
// change
%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">
</style>
<meta charset="ISO-8859-1">
<title>Home Page</title>
<%@include file="all_component/allcss.jsp"%>
</head>
<body>
	<svg 
	style="position: absolute; top: 0; left: 0; width: 100%; height: 100%; background-color: #4a5568; z-index: -1;"

  xmlns='http://www.w3.org/2000/svg'>

  <filter id='noiseFilter'>
    <feTurbulence 
      type='fractalNoise' 
      baseFrequency='0.65' 
      numOctaves='3' 
      stitchTiles='stitch' />
  </filter>

  <rect
    width='100%' 
    height='100%' 
    filter='url(#noiseFilter)' />
</svg>
	<% if(user3 == null){ %>
		<%@include file="all_component/navbar1.jsp"%>
	<% } %>
	<% if(user3 != null){ %>
		<%@include file="all_component/navbar.jsp"%>
	<% } %>
	<div class="container-fluid back-img">
		<div class="text-center">

			<marquee>
				<font color="lime" size=6 face="Elephant"><b>Welcome To
						My Website...</b></font>
			</marquee>
			<h1 class="text-white">
				<br> <i class="" aria-hidden="true"></i><font color="black"><b>
						Employee Management System</b><br></font>
			</h1>
			<% if(user3 == null){ %>
			<a href="login.jsp" class="btn btn-light"><i
				class="fa fa-user-circle-o" aria-hidden="true"></i>Login</a> <a
				href="register.jsp" class="btn btn-light"><i
				class="fa fa-user-plus" aria-hidden="true"></i>Register</a>
			<%	} %>
		</div>
		<font color="purple" face="Semi Expanded Italic" size=5><center>Online
				Employee Management Site...</center></font>

	</div>

</body>
</html>



