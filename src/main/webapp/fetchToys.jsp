<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Toy Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f7fa;
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }

        .toy-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            padding: 10px;
        }

        .toy-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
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
    </style>
</head>
<body>

<h1>Welcome to Toy Showroom</h1>

<div class="toy-grid">
    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/toystore", "root", "root");
            stmt = conn.createStatement();
            rs = stmt.executeQuery("SELECT name, price, image_url FROM toys");

            while(rs.next()) {
                String toyName = rs.getString("name");
                String toyPrice = rs.getString("price");
                String imageUrl = rs.getString("image_url"); // e.g. Toys_images/car.png
    %>
                <div class="toy-card">
                    <img src="<%= imageUrl %>" alt="<%= toyName %>">
                    <div class="toy-details">
                        <div class="toy-name"><%= toyName %></div>
                        <div class="toy-price">₹ <%= toyPrice %></div>
                        <div class="buttons">
                            <button class="btn btn-cart">Add to Cart</button>
                            <button class="btn btn-buy">Purchase</button>
                        </div>
                    </div>
                </div>
    <%
            }
        } catch(Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        } finally {
            if(rs != null) try { rs.close(); } catch(Exception e) {}
            if(stmt != null) try { stmt.close(); } catch(Exception e) {}
            if(conn != null) try { conn.close(); } catch(Exception e) {}
        }
    %>
</div>

</body>
</html>
