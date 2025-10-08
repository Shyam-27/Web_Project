import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class PurchaseServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException {
        
        int productId = Integer.parseInt(request.getParameter("productId"));
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/toystoreroom", "root", "root");

            // Insert into orders table
            ps = con.prepareStatement("INSERT INTO orders(user_id, product_id, status) VALUES (?, ?, 'Placed')");
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.executeUpdate();

            response.sendRedirect("orders.jsp"); // redirect to order summary page
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
