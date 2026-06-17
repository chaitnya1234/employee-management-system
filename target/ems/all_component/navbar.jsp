<%@page import="com.User.UserDetails"%>
<nav class="navbar navbar-expand-lg navbar-dark bg-custom navbar-custom">
	<a><img src="img/logo.jpeg" alt="logo" class="navbar-brand"
		style="width: 50px; height: 50px;" /></a>
	<button class="navbar-toggler" type="button" data-toggle="collapse"
		data-target="#navbarSupportedContent"
		aria-controls="navbarSupportedContent" aria-expanded="false"
		aria-label="Toggle navigation">
		<span class="navbar-toggler-icon"></span>
	</button>

	<div class="collapse navbar-collapse" id="navbarSupportedContent">
		<ul class="navbar-nav mr-auto">
			<li class="nav-item active"><a class="nav-link" href="index.jsp"><font
					color="black"><i class="fa fa-home" aria-hidden="true"></i>Home</font>
					<span class="sr-only">(current)</span></a></li>
			<li class="nav-item"><a class="nav-link" href="addEmployee.jsp"><i
					class="fa fa-plus-circle" aria-hidden="true"></i> New Employee</a></li>

			<li class="nav-item"><a class="nav-link" href="showEmployee.jsp"><i
					class="fa fa-address-book-o" aria-hidden="true"></i>All Employee</a></li>
		
			<li class="nav-item"><a class="nav-link" href="aboutus.jsp"><i
					class="fa fa-address-book-o" aria-hidden="true"></i>About Us</a></li>
					
			
								<li class="nav-item"><a class="nav-link"
									href="https://docs.google.com/forms/d/e/1FAIpQLSc1TGcpffBMitWOwmSWs64cjiI340OvaEQO9kX08-XZsOaJIg/viewform?usp=sf_link"><i
										class="fa fa-plus-circle" aria-hidden="true"></i>Feedback Form</a></li>
		</ul>

		<%
		UserDetails user = (UserDetails) session.getAttribute("userD");
		if (user != null) {
		%>
		<a href="login.jsp" class="btn btn-light my-2 my-sm-0 mr-2"
			type="submit"> <i class="fa fa-user-circle-o" aria-hidden="true"></i>
			<%=user.getName()%></a> <a href="LogoutServlet"
			class="btn btn-light my-2 my-sm-0" type="submit"><i
			class="fa fa-user-plus" aria-hidden="true"></i>Logout</a>

		<div class="modal fade" id="exampleModal" tabindex="-1" role="dialog"
			aria-labelledby="exampleModalLabel" aria-hidden="true">
			<div class="modal-dialog" role="document">
				<div class="modal-content">
					<div class="modal-header">
						<h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
						<button type="button" class="close" data-dismiss="modal"
							aria-label="Close">
							<span aria-hidden="true">&times;</span>
						</button>
					</div>
					<div class="modal-body">
						<div class="container text-center">
							<i class="bi bi-person"></i>
						</div>
						<h5></h5>
						<table class="table">
							<tbody>
								<tr>
									<th>User Id</th>
									<td><%=user.getId()%></td>
								</tr>
								<tr>
									<th>Full Name</th>
									<td><%=user.getName()%></td>
								</tr>
								<tr>
									<th>Email Id</th>
									<td><%=user.getEmail()%></td>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>

		<%
		} else {
		%>
		<a href="login.jsp" class="btn btn-light my-2 my-sm-0 mr-2"
			type="submit"><i class="fa fa-user-circle-o" aria-hidden="true"></i>Login</a>
		<a href="register.jsp" class="btn btn-light my-2 my-sm-0"
			type="submit"><i class="fa fa-user-plus" aria-hidden="true"></i>Register</a>
		<%
		}
		%>
	</div>
</nav>