import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.PrintWriter;

public class SessionDataServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        HttpSession session = request.getSession(false);
        PrintWriter out = response.getWriter();

        if (session != null && session.getAttribute("userName") != null) {
            String name = (String) session.getAttribute("userName");
            String email = (String) session.getAttribute("userEmail");

            out.print("{\"loggedIn\": true, \"name\": \"" + name + "\", \"email\": \"" + email + "\"}");
        } else {
            out.print("{\"loggedIn\": false}");
        }
        out.flush();
    }
}

