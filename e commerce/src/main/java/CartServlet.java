import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;

public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String product = request.getParameter("product");
        int price = Integer.parseInt(request.getParameter("price"));

        Map<String, Map<String, Object>> cart = (Map<String, Map<String, Object>>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
        }

        String alert;
        if (cart.containsKey(product)) {
            alert = "Product already in cart!";
        } else {
            Map<String, Object> item = new HashMap<>();
            item.put("price", price);
            item.put("quantity", 1);
            cart.put(product, item);
            alert = "Product added to cart!";
        }

        session.setAttribute("cart", cart);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<script type='text/javascript'>");
        out.println("alert('" + alert + "');");
        out.println("window.location.href = 'cart.jsp';");
        out.println("</script>");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
