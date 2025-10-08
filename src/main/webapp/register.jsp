<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Register - Toy Showroom</title>
<link rel="stylesheet" href="CSS/style.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
function validateRegisterForm() {
    let username = document.forms["regForm"]["username"].value.trim();
    let email = document.forms["regForm"]["email"].value.trim();
    let password = document.forms["regForm"]["password"].value.trim();
    let emailMsg = document.getElementById("emailMsg").innerText;
    let errorMsg = "";

    if (username.length < 3) {
        errorMsg = "Username must be at least 3 characters long.";
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        errorMsg = "Please enter a valid email.";
    } else if (password.length < 5) {
        errorMsg = "Password must be at least 5 characters long.";
    } else if (emailMsg.includes("❌")) {
        errorMsg = "Email is already registered or invalid.";
    }

    if (errorMsg) {
        document.getElementById("regError").innerText = errorMsg;
        document.getElementById("regError").style.display = "block";
        return false;
    }
    return true;
}

$(document).ready(function () {
    $("#email").on("keyup blur", function () {
        let email = $(this).val().trim();
        let msgDiv = $("#emailMsg");

        if (email.length > 0) {
            $.ajax({
                url: "http://localhost/Toy_Showroom/Validate.php",
                method: "GET",
                data: { email: email },
                success: function (response) {
                    msgDiv.text(response);

                    if (response.includes("❌")) {
                        msgDiv.css("color", "red");
                    } else if (response.includes("✅")) {
                        msgDiv.css("color", "green");
                    } else {
                        msgDiv.css("color", "black");
                    }
                },
                error: function () {
                    msgDiv.text("Error validating email.").css("color", "red");
                }
            });
        } else {
            msgDiv.text("");
        }
    });
});
</script>
</head>
<body>

<div class="form-container">
    <h2>Register</h2>
    <form name="regForm"
        action="<%=request.getContextPath()%>/RegisterServlet" method="post"
        onsubmit="return validateRegisterForm();">

        <input type="text" name="username" placeholder="Enter Username" required><br>

        <input type="email" id="email" name="email" placeholder="Enter Email" required><br>
        <div id="emailMsg" style="font-weight:bold;"></div><br>

        <input type="password" name="password" placeholder="Enter Password" required><br>

        <button type="submit">Register</button>
        <div id="regError" class="error"></div>
    </form>
    <p><a href="login.jsp">Already have an account? Login</a></p>
</div>

</body>
</html>
