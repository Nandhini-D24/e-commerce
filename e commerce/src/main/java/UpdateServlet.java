import java.io.IOException;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;



@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Map<String, Map<String, Object>> cart = (Map<String, Map<String, Object>>) session.getAttribute("cart");

        if (cart == null) {
            response.sendRedirect("cart.jsp");
            return;
        }

        String action = request.getParameter("action");
        String productName = request.getParameter("product");

        if (cart.containsKey(productName)) {
            Map<String, Object> product = cart.get(productName);
            int quantity = (int) product.get("quantity");

            switch (action) {
                case "increase":
                    product.put("quantity", quantity + 1);
                    break;
                case "decrease":
                    if (quantity > 1) {
                        product.put("quantity", quantity - 1);
                    } else {
                        cart.remove(productName);
                    }
                    break;
                case "remove":
                    cart.remove(productName);
                    break;
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}
