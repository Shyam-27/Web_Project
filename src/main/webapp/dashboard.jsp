<%@ page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<title>Toy Dashboard</title>
<style>
body {
	font-family: Arial, sans-serif;
	background: #f5f7fa;
	margin: 0;
	padding: 0;
}

/* HEADER */
header {
	background: #007bff;
	color: white;
	padding: 15px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	position: sticky;
	top: 0;
	z-index: 1000;
}

header h2 {
	margin: 0;
}

nav a {
	color: white;
	margin-left: 20px;
	text-decoration: none;
	font-size: 16px;
}

nav a:hover {
	text-decoration: underline;
}

/* MAIN CONTENT */
main {
	padding: 20px;
}

h1 {
	text-align: center;
	margin-bottom: 20px;
	color: #333;
}

/* SEARCH BAR */
.search-bar {
	text-align: center;
	margin-bottom: 20px;
}

.search-bar input[type="text"] {
	width: 300px;
	padding: 10px;
	border-radius: 6px;
	border: 1px solid #ccc;
	font-size: 16px;
}

.search-bar button {
	padding: 10px 15px;
	border: none;
	border-radius: 6px;
	background: #007bff;
	color: white;
	font-size: 16px;
	cursor: pointer;
	margin-left: 10px;
}

.search-bar button:hover {
	background: #0056b3;
}

/* CATEGORY NAV BAR */
.category-nav {
	display: flex;
	justify-content: center;
	flex-wrap: wrap;
	margin-bottom: 30px;
}

.category-nav a {
	margin: 8px;
	padding: 10px 18px;
	border-radius: 20px;
	background: #e9ecef;
	color: #333;
	text-decoration: none;
	font-size: 15px;
	transition: 0.3s;
}

.category-nav a:hover {
	background: #007bff;
	color: white;
}

.category-nav a.active {
	background: #28a745;
	color: white;
}

/* TOY GRID */
.toy-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
	gap: 20px;
	padding: 10px;
}

.toy-card {
	background: #fff;
	border-radius: 12px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	overflow: hidden;
	transition: transform 0.3s ease;
	text-align: center;
}

.toy-card:hover {
	transform: translateY(-8px);
}

.toy-card img {
	width: 100%;
	height: 180px;
	object-fit: cover;
	border-bottom: 2px solid #eee;
}

.toy-details {
	padding: 15px;
}

.toy-name {
	font-size: 18px;
	font-weight: bold;
	color: #444;
	margin-bottom: 8px;
}

.toy-price {
	font-size: 16px;
	color: #28a745;
	margin-bottom: 12px;
}

.buttons {
	display: flex;
	justify-content: space-around;
	margin-top: 10px;
}

.btn {
	padding: 8px 14px;
	border: none;
	border-radius: 8px;
	cursor: pointer;
	font-size: 14px;
	transition: 0.3s;
}

.btn-cart {
	background: #007bff;
	color: white;
}

.btn-cart:hover {
	background: #0056b3;
}

.btn-buy {
	background: #28a745;
	color: white;
}

.btn-buy:hover {
	background: #1e7e34;
}

/* FOOTER */
footer {
	background: #333;
	color: #ddd;
	text-align: center;
	padding: 15px 10px;
	margin-top: 40px;
}

footer p {
	margin: 5px 0;
}

footer a {
	color: #28a745;
	text-decoration: none;
}

footer a:hover {
	text-decoration: underline;
}
</style>
</head>
<body>

	<!-- HEADER -->
	<header>
		<h2>Toy Showroom</h2>
		<nav>
			<a href="dashboard.jsp">Home</a> <a href="cart.jsp">Cart</a> <a
				href="orders.jsp">Orders</a> <a href="contact.jsp">Contact</a>
		</nav>
	</header>

	<!-- MAIN -->
	<main>
		<h1>Welcome to Toy Showroom</h1>

		<!-- Search Bar -->
		<div class="search-bar">
			<form method="get" action="dashboard.jsp">
				<input type="text" name="search" placeholder="Search toys..."
					value="<%=request.getParameter("search") != null ? request.getParameter("search") : ""%>">
				<button type="submit">Search</button>
			</form>
		</div>

		<!-- Category Nav -->
		<div class="category-nav">
			<%
			String currentCategory = request.getParameter("category") != null ? request.getParameter("category") : "All";
			%>
			<a href="dashboard.jsp"
				class="<%=currentCategory.equals("All") ? "active" : ""%>">All</a> <a
				href="dashboard.jsp?category=Dolls"
				class="<%=currentCategory.equals("Dolls") ? "active" : ""%>">Dolls</a>
			<a href="dashboard.jsp?category=Vehicles"
				class="<%=currentCategory.equals("Vehicles") ? "active" : ""%>">Vehicles</a>
			<a href="dashboard.jsp?category=Drones"
				class="<%=currentCategory.equals("Drones") ? "active" : ""%>">Drones</a>
			<a href="dashboard.jsp?category=Building Blocks"
				class="<%=currentCategory.equals(" Building Blocks") ? "active" : ""%>">Building
				Blocks</a>
		</div>

		<div class="toy-grid">
			<%
			Connection conn = null;
			PreparedStatement stmt = null;
			ResultSet rs = null;
			String search = request.getParameter("search");

			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/toyshowroom", "root", "root");

				String query = "SELECT name, price, image, category FROM toys WHERE 1=1";

				if (search != null && !search.trim().isEmpty()) {
					query += " AND name LIKE ?";
				}
				if (request.getParameter("category") != null && !request.getParameter("category").equals("All")) {
					query += " AND category = ?";
				}

				stmt = conn.prepareStatement(query);

				int paramIndex = 1;
				if (search != null && !search.trim().isEmpty()) {
					stmt.setString(paramIndex++, "%" + search + "%");
				}
				if (request.getParameter("category") != null && !request.getParameter("category").equals("All")) {
					stmt.setString(paramIndex++, request.getParameter("category"));
				}

				rs = stmt.executeQuery();
				boolean hasResults = false;

				while (rs.next()) {
					hasResults = true;
					String toyName = rs.getString("name");
					String toyPrice = rs.getString("price");
					String imageUrl = rs.getString("image");
			%>
			<div class="toy-card">
				<img src="<%=request.getContextPath() + "/" + imageUrl%>"
					alt="<%=toyName%>">
				<div class="toy-details">
					<div class="toy-name"><%=toyName%></div>
					<div class="toy-price">
						₹<%=toyPrice%></div>
					<div class="buttons">
						<form action="cart.jsp" method="post">
							<input type="hidden" name="toyName" value="<%=toyName%>">
							<input type="hidden" name="toyPrice" value="<%=toyPrice%>">
							<button type="submit" class="btn btn-cart">Add to Cart</button>
						</form>
						<!-- Purchase Button -->
						<form method="post" action="purchase.jsp" style="display: inline;">
							<input type="hidden" name="toyName" value="<%=toyName%>">
							<input type="hidden" name="toyPrice" value="<%=toyPrice%>">
							<button type="submit" class="btn btn-buy">Purchase</button>
						</form>


					</div>
				</div>
			</div>
			<%
			}
			if (!hasResults) {
			out.println("<p style='text-align:center; color:red;'>No toys found.</p>");
			}
			} catch (Exception e) {
			out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
			} finally {
			if (rs != null)
			try {
				rs.close();
			} catch (Exception e) {
			}
			if (stmt != null)
			try {
				stmt.close();
			} catch (Exception e) {
			}
			if (conn != null)
			try {
				conn.close();
			} catch (Exception e) {
			}
			}
			%>
		</div>
	</main>

	<!-- FOOTER -->
	<footer>
		<p>&copy; 2025 Toy Showroom. All rights reserved.</p>
		<p>
			Contact us: <a href="mailto:support@toyshowroom.com">support@toyshowroom.com</a>
		</p>
	</footer>

</body>
</html>
