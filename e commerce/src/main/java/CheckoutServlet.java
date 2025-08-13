import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String paymentMethod = request.getParameter("paymentMethod");
        String cartDetails = request.getParameter("cartDetails");

        Connection con = null;
        PreparedStatement pst = null;

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to database
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/instamart?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "Nandhini@good1");

            // Insert into table
            String sql = "INSERT INTO orders (customer_name, address, phone, payment_method, order_details) VALUES (?, ?, ?, ?, ?)";
            pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, address);
            pst.setString(3, phone);
            pst.setString(4, paymentMethod);
            pst.setString(5, cartDetails);

            int rows = pst.executeUpdate();
            

            if (rows > 0) {
                // Redirect to success page
                response.sendRedirect("order_success.jsp");
            } else {
                response.getWriter().println("❌ Order not saved. Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if (pst != null) pst.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
