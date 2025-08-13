
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // DB credentials
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/instamart";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "Nandhini@good1";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Map<String, Map<String, Object>> cart = (Map<String, Map<String, Object>>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp?message=Cart is empty");
            return;
        }

        // Get customer details
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String paymentMethod = request.getParameter("paymentMethod");

        double totalAmount = 0.0;
        for (Map<String, Object> details : cart.values()) {
            double price = (double) details.get("price");
            int qty = (int) details.get("quantity");
            totalAmount += price * qty;
        }

        Connection conn = null;
        PreparedStatement orderStmt = null;
        PreparedStatement itemStmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);

            // Insert into orders table
            String orderSql = "INSERT INTO orders (customer_name, address, payment_method, total_amount) VALUES (?, ?, ?, ?)";
            orderStmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setString(1, name);
            orderStmt.setString(2, address);
            orderStmt.setString(3, paymentMethod);
            orderStmt.setDouble(4, totalAmount);
            orderStmt.executeUpdate();

            // Get generated order_id
            rs = orderStmt.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            // Insert each item into order_items table
            String itemSql = "INSERT INTO order_items (order_id, product_name, quantity, price) VALUES (?, ?, ?, ?)";
            itemStmt = conn.prepareStatement(itemSql);
            for (Map.Entry<String, Map<String, Object>> entry : cart.entrySet()) {
                String productName = entry.getKey();
                double price = (double) entry.getValue().get("price");
                int quantity = (int) entry.getValue().get("quantity");

                itemStmt.setInt(1, orderId);
                itemStmt.setString(2, productName);
                itemStmt.setInt(3, quantity);
                itemStmt.setDouble(4, price);
                itemStmt.addBatch();
            }
            itemStmt.executeBatch();

            // Clear cart after checkout
            session.removeAttribute("cart");

            // Redirect to confirmation
            response.sendRedirect("orderConfirmation.jsp?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=Database error");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (orderStmt != null) orderStmt.close(); } catch (Exception ignored) {}
            try { if (itemStmt != null) itemStmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}

        