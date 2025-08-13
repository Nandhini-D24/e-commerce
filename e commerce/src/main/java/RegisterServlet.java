import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class RegisterServlet extends HttpServlet {

    // simple check: must be something before @ and domain exactly gmail.com
    private boolean isValidGmail(String email) {
        return email != null && email.matches("^[\\w.%+-]+@gmail\\.com$");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (name == null || name.isBlank() ||
            email == null || email.isBlank() ||
            password == null || password.isBlank()) {
            response.sendRedirect("register.html?error=missing");
            return;
        }

        if (!isValidGmail(email)) {
            response.sendRedirect("register.html?error=invalid");
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement checkStmt = conn.prepareStatement("SELECT 1 FROM users WHERE email = ?");
            checkStmt.setString(1, email);
            try (ResultSet rs = checkStmt.executeQuery()) {
                if (rs.next()) {
                    // already registered
                    response.sendRedirect("register.html?error=exists");
                    return;
                }
            }

            // insert new user (note: in production, hash password)
            PreparedStatement insert = conn.prepareStatement(
                "INSERT INTO users(name, email, password) VALUES (?, ?, ?)"
            );
            insert.setString(1, name);
            insert.setString(2, email);
            insert.setString(3, password);
            int added = insert.executeUpdate();
            if (added > 0) {
                response.sendRedirect("register.html?msg=registered");
            } else {
                response.sendRedirect("register.html?error=failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.html?error=exception");
        }
    }
}



