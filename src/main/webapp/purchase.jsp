<%@ page import="java.util.*,java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<title>Confirm Purchase</title>
<style>
body {
	font-family: Arial, sans-serif;
	background: #f5f7fa;
	margin: 0;
	padding: 0;
}

header {
	background: #007bff;
	color: white;
	padding: 15px;
	text-align: center;
}

h1 {
	margin: 20px 0;
	text-align: center;
}

table {
	width: 60%;
	margin: 20px auto;
	border-collapse: collapse;
	background: #fff;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

th, td {
	padding: 12px;
	text-align: center;
	border: 1px solid #ddd;
}

th {
	background: #007bff;
	color: white;
}

form {
	width: 50%;
	margin: 20px auto;
	background: #fff;
	padding: 20px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	border-radius: 10px;
}

input, textarea {
	width: 100%;
	padding: 10px;
	margin: 8px 0;
	border-radius: 6px;
	border: 1px solid #ccc;
	font-size: 16px;
}

button {
	padding: 12px 20px;
	background: #28a745;
	color: white;
	border: none;
	border-radius: 6px;
	font-size: 16px;
	cursor: pointer;
}

button:hover {
	background: #218838;
}

.confirmation {
	text-align: center;
	margin: 30px auto;
	width: 60%;
	background: #d4edda;
	color: #155724;
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}
</style>
</head>
<body>

	<header>
		<h1>Confirm Your Purchase</h1>
	</header>

	<%
	String[] toyNames = request.getParameterValues("toyName");
	String[] toyPrices = request.getParameterValues("toyPrice");

	// If form not submitted yet, show items + form
	if (toyNames != null && toyPrices != null && request.getParameter("confirm") == null) {
	%>
	<table>
		<tr>
			<th>Toy Name</th>
			<th>Price (₹)</th>
		</tr>
		<%
		int total = 0;
		for (int i = 0; i < toyNames.length; i++) {
			total += (int) Double.parseDouble(toyPrices[i]);
		%>
		<tr>
			<td><%=toyNames[i]%></td>
			<td>₹<%=(int) Double.parseDouble(toyPrices[i])%></td>
		</tr>
		<%
		}
		%>
		<tr>
			<th>Total</th>
			<th>₹<%=total%></th>
		</tr>
	</table>

	<form method="post" action="purchase.jsp">
		<%
		for (int i = 0; i < toyNames.length; i++) {
		%>
		<input type="hidden" name="toyName" value="<%=toyNames[i]%>">
		<input type="hidden" name="toyPrice" value="<%=toyPrices[i]%>">
		<%
		}
		%>
		<input type="text" name="customerName" placeholder="Your Name"
			required> <input type="email" name="customerEmail"
			placeholder="Your Email" required>
		<textarea name="customerAddress" placeholder="Your Address" rows="3"
			required></textarea>
		<input type="text" name="paymentMethod"
			placeholder="Payment Method (Cash/Card)" required>
		<button type="submit" name="confirm" value="yes">Confirm
			Order</button>
	</form>

	<%
	} else if ("yes".equals(request.getParameter("confirm"))) {
	String name = request.getParameter("customerName");
	String email = request.getParameter("customerEmail");
	String address = request.getParameter("customerAddress");
	String payment = request.getParameter("paymentMethod");

	toyNames = request.getParameterValues("toyName");
	toyPrices = request.getParameterValues("toyPrice");

	Connection conn = null;
	PreparedStatement pst = null;

	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/toyshowroom", "root", "root");

		String sql = "INSERT INTO orders (customer_name, customer_email, customer_address, payment_method, toy_name, price, order_date) VALUES (?, ?, ?, ?, ?, ?, NOW())";
		pst = conn.prepareStatement(sql);

		int grandTotal = 0;
		for (int i = 0; i < toyNames.length; i++) {
			pst.setString(1, name);
			pst.setString(2, email);
			pst.setString(3, address);
			pst.setString(4, payment);
			pst.setString(5, toyNames[i]);
			pst.setInt(6, (int) Double.parseDouble(toyPrices[i]));
			pst.executeUpdate();

			grandTotal += (int) Double.parseDouble(toyPrices[i]);
		}
	%>

	<div class="confirmation">
		<h2>
			Thank you
			<%=name%>!
		</h2>
		<p>
			Your order for
			<%=toyNames.length%>
			item(s) has been confirmed.
		</p>
		<p>
			Total Amount: ₹<%=grandTotal%></p>
		<p>
			Delivery Address:
			<%=address%></p>
		<p>
			Payment Method:
			<%=payment%></p>
	</div>

	<%
	} catch (Exception e) {
	out.println("<p style='text-align:center;color:red;'>Error: " + e.getMessage() + "</p>");
	} finally {
	if (pst != null)
		try {
			pst.close();
		} catch (Exception e) {
		}
	if (conn != null)
		try {
			conn.close();
		} catch (Exception e) {
		}
	}
	}
	%>

</body>
</html>
