<%@ page import="java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<title>Cart</title>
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
	padding: 10px;
	text-align: center;
}

table {
	width: 60%;
	margin: 20px auto;
	border-collapse: collapse;
	background: white;
	box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
}

th, td {
	padding: 10px;
	text-align: center;
	border: 1px solid #ddd;
}

th {
	background: #007bff;
	color: white;
}

.btn {
	padding: 8px 16px;
	background: #28a745;
	color: white;
	text-decoration: none;
	border-radius: 4px;
	margin: 5px;
	cursor: pointer;
}

.btn:hover {
	background: #218838;
}

.btn-clear {
	background: #dc3545;
}

.btn-clear:hover {
	background: #b02a37;
}

.btn-remove {
	background: #ffc107;
}

.btn-remove:hover {
	background: #e0a800;
}
</style>
<script>
function removeItem(index) {
  fetch('cart.jsp', {
    method: 'POST',
    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
    body: 'remove=' + index + '&ajax=true'
  })
  .then(response => response.text())
  .then(html => {
    document.getElementById('cartTable').innerHTML = html;
  })
  .catch(err => console.error(err));
}
</script>
</head>
<body>

	<header>
		<h1>Your Cart</h1>
	</header>

	<%
	// Get cart from session
	List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
	if (cart == null) {
		cart = new ArrayList<>();
		session.setAttribute("cart", cart);
	}

	// Handle new item addition
	String toyName = request.getParameter("toyName");
	String toyPrice = request.getParameter("toyPrice");

	if (toyName != null && toyPrice != null) {
		Map<String, String> item = new HashMap<>();
		item.put("name", toyName);
		item.put("price", toyPrice);
		cart.add(item);
	}

	// Handle clear cart
	if ("clear".equals(request.getParameter("action"))) {
		cart.clear();
	}

	// Handle remove item
	String removeIndexStr = request.getParameter("remove");
	if (removeIndexStr != null) {
		int removeIndex = Integer.parseInt(removeIndexStr);
		if (removeIndex >= 0 && removeIndex < cart.size()) {
			cart.remove(removeIndex);
		}
	}

	// If AJAX request, return only table HTML
	if ("true".equals(request.getParameter("ajax"))) {
	%>
	<div>
		<table>
			<tr>
				<th>Toy Name</th>
				<th>Price (₹)</th>
				<th>Action</th>
			</tr>
			<%
			int total = 0;
			for (int i = 0; i < cart.size(); i++) {
				Map<String, String> item = cart.get(i);
				total += (int) Double.parseDouble(item.get("price"));
			%>
			<tr>
				<td><%=item.get("name")%></td>
				<td>₹<%=(int) Double.parseDouble(item.get("price"))%></td>
				<td><button class="btn btn-remove" onclick="removeItem(<%=i%>)">Remove</button></td>
			</tr>
			<%
			}
			%>
			<tr>
				<th>Total</th>
				<th>₹<%=total%></th>
				<th></th>
			</tr>
		</table>
	</div>
	<%
	return;
	}
	%>

	<div id="cartTable">
		<%
		if (!cart.isEmpty()) {
		%>
		<table>
			<tr>
				<th>Toy Name</th>
				<th>Price (₹)</th>
				<th>Action</th>
			</tr>
			<%
			int total = 0;
			for (int i = 0; i < cart.size(); i++) {
				Map<String, String> item = cart.get(i);
				total += (int) Double.parseDouble(item.get("price"));
			%>
			<tr>
				<td><%=item.get("name")%></td>
				<td>₹<%=(int) Double.parseDouble(item.get("price"))%></td>
				<td><button class="btn btn-remove" onclick="removeItem(<%=i%>)">Remove</button></td>
			</tr>
			<%
			}
			%>
			<tr>
				<th>Total</th>
				<th>₹<%=total%></th>
				<th></th>
			</tr>
		</table>
		<%
		} else {
		%>
		<h2 style="text-align: center; color: red; margin-top: 20px;">Your
			cart is empty.</h2>
		<%
		}
		%>
	</div>

	<div style="text-align: center; margin-top: 20px;">
		<a href="dashboard.jsp" class="btn">Continue Shopping</a>

		<%
		if (!cart.isEmpty()) {
		%>
		<form method="post" action="purchase.jsp" style="display: inline;">
			<%
			for (Map<String, String> item : cart) {
			%>
			<input type="hidden" name="toyName" value="<%=item.get("name")%>">
			<input type="hidden" name="toyPrice" value="<%=item.get("price")%>">
			<%
			}
			%>
			<button type="submit" class="btn">Purchase</button>
		</form>

		<form method="post" action="cart.jsp" style="display: inline;">
			<input type="hidden" name="action" value="clear">
			<button type="submit" class="btn btn-clear">Clear Cart</button>
		</form>
		<%
		}
		%>
	</div>

</body>
</html>
