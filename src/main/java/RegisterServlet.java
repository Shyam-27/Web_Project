import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String username = request.getParameter("username");
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement check = con.prepareStatement("SELECT * FROM users WHERE username=?");
			check.setString(1, username);
			ResultSet rs = check.executeQuery();

			if (rs.next()) {
				// Username exists
				response.sendRedirect("register.jsp?error=Username+already+exists");
			} else {
				PreparedStatement ps = con
						.prepareStatement("INSERT INTO users(username, email, password) VALUES(?,?,?)");
				ps.setString(1, username);
				ps.setString(2, email);
				ps.setString(3, password);

				int i = ps.executeUpdate();
				if (i > 0) {
					response.sendRedirect("dashboard.jsp?msg=Registered+Successfully!");
				} else {
					response.sendRedirect("register.jsp?error=Error+in+Registration");
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("register.jsp?msg=Exception+Occurred");
		}
	}
}
