<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login - Toy Showroom</title>
<link rel="stylesheet" href="CSS/style.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
	function validateLoginForm() {
		let username = document.forms["loginForm"]["username"].value.trim();
		let password = document.forms["loginForm"]["password"].value.trim();

		if (username === "" || password === "") {
			document.getElementById("loginError").innerText = "All fields are required.";
			document.getElementById("loginError").style.display = "block";
			return false;
		}
		return true;
	}

	// AJAX for live username check
	$(document).ready(function () {
		$("#username").on("keyup blur", function () {
			let inputVal = $(this).val().trim();
			if (inputVal.length > 0) {
				$.ajax({
					url: "UserCheckServlet",   // servlet URL mapping
					method: "GET",
					data: { username: inputVal },
					success: function (response) {
						$("#welcomeMsg").text(response);
					},
					error: function () {
						$("#welcomeMsg").text("Error checking user.");
					}
				});
			} else {
				$("#welcomeMsg").text("");
			}
		});
	});
</script>
</head>
<body>
	<div class="form-container">
		<h2>Login</h2>
		<form name="loginForm"
			action="<%=request.getContextPath()%>/LoginServlet" method="post"
			onsubmit="return validateLoginForm();">
			<input type="text" id="username" name="username" placeholder="Enter Username"
				required><br>
			<input type="password" name="password" placeholder="Enter Password" required><br>
			<button type="submit">Login</button>
			<div id="loginError" class="error"></div>
		</form>

		<!-- Dynamic Welcome Message -->
		<p id="welcomeMsg" style="color:green; font-weight:bold;"></p>

		<p><a href="register.jsp">Don't have an account? Register</a></p>
	</div>
</body>
</html>
