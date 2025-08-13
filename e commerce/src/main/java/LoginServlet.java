import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT name, password FROM users WHERE email = ?");
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String stored = rs.getString("password");
                    // TODO: if hashed, verify appropriately. Here plain text:
                    if (stored.equals(password)) {
                        // set session attributes
                        HttpSession session = request.getSession();
                        session.setAttribute("username", rs.getString("name"));
                        session.setAttribute("email", email);
                        // successful login: show alert then go to index.jsp
                        response.sendRedirect("login.html?msg=loginSuccess");
                        return;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // fall through to error
        }
        // bad credentials
        response.sendRedirect("login.html?error=badcred");
    }
}

   