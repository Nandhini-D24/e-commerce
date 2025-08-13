
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");
%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.util.Map.Entry" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout - Instamart</title>
    <style>
    
        body { font-family: Arial, sans-serif; background: #f4f4f4; margin: 0; padding: 0; }
        .container { width: 60%; margin: auto; background: white; padding: 20px; margin-top: 50px; box-shadow: 0 2px 8px rgba(0,0,0,0.2); }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        table, th, td { border: 1px solid #ccc; }
        th, td { padding: 10px; text-align: center; }
        .total { font-weight: bold; font-size: 18px; }
        .checkout-btn { background: green; color: white; padding: 10px 20px; border: none; cursor: pointer; width: 100%; }
        .checkout-btn:hover { background: darkgreen; }
        h3 { margin-top: 30px; }
        label { font-weight: bold; }
        input, textarea, select { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ccc; border-radius: 4px; }
        .payment-details { display: none; margin-top: 10px; }
         nav {
      background-color: #ffffff;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 50px;
      position: sticky;
      top: 0;
      z-index: 1000;
    }

    .nav-left, .nav-right {
      display: flex;
      align-items: center;
      gap: 25px;
    }

    .nav-link {
      text-decoration: none;
      color: #333;
      font-weight: 500;
      font-size: 16px;
    }

    .nav-link:hover {
      color: #27ae60;
    }

    .navbar-brand {
      font-size: 28px;
      font-weight: 700;
      color: #27ae60;
      text-decoration: none;
    }

    .dropdown {
      position: relative;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      top: 30px;
      left: 0;
      background-color: #fff;
      border: 1px solid #ccc;
      border-radius: 8px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      min-width: 180px;
      z-index: 999;
      flex-direction: column;
    }

    .dropdown-content a {
      padding: 12px 15px;
      text-decoration: none;
      color: #333;
      border-bottom: 1px solid #eee;
      font-size: 14px;
    }

    .dropdown-content a:hover {
      background-color: #f0f0f0;
      color: #27ae60;
    }

    .dropdown:hover .dropdown-content {
      display: flex;
    }

    .search-box {
      padding-left: 20px;
    }

    .search-box input {
      padding: 6px 10px;
      font-size: 14px;
      border-radius: 5px;
      border: 1px solid #ccc;
    }
        
    </style>
    <script>
        function showPaymentFields(method) {
            document.getElementById("cardDetails").style.display = (method === "Card") ? "block" : "none";
            document.getElementById("upiDetails").style.display = (method === "UPI") ? "block" : "none";
        }
    </script>
</head>
<body>

<div class="container">
    <h2>Checkout</h2>
    <nav style="background:#fff; box-shadow:0 2px 5px rgba(0,0,0,0.1); position:sticky; top:0; z-index:1000; padding:10px 20px; display:flex; flex-wrap:wrap; justify-content:space-between; gap:10px; font-family:'Segoe UI',sans-serif;">
  <!-- left side -->
  <div style="display:flex; align-items:center; gap:15px; flex-wrap:wrap;">
    <a href="index.jsp" style="font-weight:700; font-size:22px; color:#27ae60; text-decoration:none;">Instamart</a>

   <div style="position:relative;" class="dropdown">
  <div style="cursor:pointer; padding:6px 10px; border-radius:6px; font-size:14px; display:inline-block;">All Products ▾</div>
  <div class="dropdown-menu" 
       style="display:none; position:absolute; top:100%; left:0; background:#fff; border:1px solid #ccc; border-radius:6px; box-shadow:0 6px 18px rgba(0,0,0,0.1); min-width:160px; z-index:1000;">
    <a href="vegetables.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Vegetables</a>
    <a href="fruits.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Fruits</a>
    <a href="cookies.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Biscuits</a>
    <a href="icecream.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Ice Cream</a>
    <a href="snacks.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Snacks</a>
  </div>
</div>
   
    <a href="about.jsp" style="text-decoration:none; padding:6px 10px; border-radius:6px; color:#333; font-size:14px;">About 📢</a>
    <a href="contact.jsp" style="text-decoration:none; padding:6px 10px; border-radius:6px; color:#333; font-size:14px;">Contact 📞</a>
  </div>

  <!-- right side -->
  <div style="display:flex; align-items:center; gap:15px; flex-wrap:wrap;">
    <div style="position:relative;">
     <form action="search.jsp" method="get" style="display:flex; gap:4px; margin-bottom: 20px;">
    <input type="text" name="query" placeholder="Search for products..." 
           style="padding:6px 10px; border:1px solid #ccc; border-radius:6px; font-size:14px; width:180px;" 
           required>
    <button type="submit" 
            style="background:#27ae60; color:#fff; border:none; padding:6px 12px; border-radius:6px; cursor:pointer;">
        Search
    </button>
</form>
     
      <div id="nav-suggestions" style="position:absolute; top:36px; left:0; right:0; background:#fff; border:1px solid #ccc; border-radius:6px; box-shadow:0 6px 18px rgba(0,0,0,0.1); max-height:200px; overflow:auto; display:none; z-index:1001; font-size:14px;"></div>
    </div>

    <% if (username != null) { %>
      <div style="padding:6px 10px; border-radius:6px; background:#f0f0f0; font-size:14px;">Hi, <%= username %></div>
      <a href="profile.jsp" style="text-decoration:none; padding:6px 10px; border-radius:6px; font-size:14px; color:#333;">Profile 👤</a>
    <% } else { %>
      <a href="login.html" style="text-decoration:none; padding:6px 10px; border-radius:6px; font-size:14px; color:#333;">Login 🔐</a>
      <a href="register.html" style="text-decoration:none; padding:6px 10px; border-radius:6px; font-size:14px; color:#333;">Register ✍🏻</a>
    <% } %>

    <a href="cart.jsp" style="text-decoration:none; padding:6px 10px; border-radius:6px; font-size:14px; color:#333;">Cart 🛒</a>
  </div>
</nav>

    

<%
    // Get the cart from session
    Map<String, Map<String, Object>> cart = (Map<String, Map<String, Object>>) session.getAttribute("cart");
    double totalAmount = 0;

    if (request.getMethod().equalsIgnoreCase("POST")) {
        // ----- PROCESS FORM -----
        String customername = request.getParameter("customername");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String paymentMethod = request.getParameter("paymentMethod");

        // Build order details string
        StringBuilder orderDetails = new StringBuilder();
        if (cart != null) {
            for (Entry<String, Map<String, Object>> entry : cart.entrySet()) {
                String product = entry.getKey();
                int quantity = ((Number) entry.getValue().get("quantity")).intValue();
                double price = ((Number) entry.getValue().get("price")).doubleValue();
                double productTotal = price * quantity;
                totalAmount += productTotal;

                orderDetails.append(product)
                            .append(" - Qty: ").append(quantity)
                            .append(", Price: ₹").append(price)
                            .append(", Total: ₹").append(productTotal)
                            .append("\n");
            }
        }
        orderDetails.append("Grand Total: ₹").append(totalAmount);

        // Save to MySQL
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/instamart?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root", "Nandhini@good1"
            );

            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO orders (customer_name, address, phone, payment_method, order_details) VALUES (?, ?, ?, ?, ?)"
            );
            pst.setString(1, customername);
            pst.setString(2, address);
            pst.setString(3, phone);
            pst.setString(4, paymentMethod);
            pst.setString(5, orderDetails.toString());
            pst.executeUpdate();

            con.close();

            // ✅ Clear the cart
            session.removeAttribute("cart");

            // Redirect to thank you page
            response.sendRedirect("order_success.jsp");
            return;
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error saving order: " + e.getMessage() + "</p>");
        }
    }

    if (cart != null && !cart.isEmpty()) {
%>
    <table>
        <tr>
            <th>Product</th>
            <th>Quantity</th>
            <th>Price (₹)</th>
            <th>Total (₹)</th>
        </tr>
        <%
            for (Entry<String, Map<String, Object>> entry : cart.entrySet()) {
                String product = entry.getKey();
                int quantity = ((Number) entry.getValue().get("quantity")).intValue();
                double price = ((Number) entry.getValue().get("price")).doubleValue();
                double productTotal = price * quantity;
                totalAmount += productTotal;
        %>
        <tr>
            <td><%= product %></td>
            <td><%= quantity %></td>
            <td><%= price %></td>
            <td><%= productTotal %></td>
        </tr>
        <% } %>
        <tr>
            <td colspan="3" class="total">Grand Total</td>
            <td class="total">₹<%= totalAmount %></td>
        </tr>
    </table>

    <form method="post">
        <h3>Shipping Details</h3>
        <label>Name:</label>
        <input type="text" name="customername" required>

        <label>Address:</label>
        <textarea name="address" required></textarea>

        <label>Phone Number:</label>
        <input type="text" name="phone" required>

        <h3>Payment Method</h3>
        <label><input type="radio" name="paymentMethod" value="Cash on Delivery" checked onclick="showPaymentFields('COD')"> Cash on Delivery</label><br>
        <label><input type="radio" name="paymentMethod" value="Card" onclick="showPaymentFields('Card')"> Credit/Debit Card</label><br>
        <label><input type="radio" name="paymentMethod" value="UPI" onclick="showPaymentFields('UPI')"> UPI</label>

        <!-- Card Payment Fields -->
        <div id="cardDetails" class="payment-details">
            <label>Cardholder Name:</label>
            <input type="text" name="cardName">

            <label>Card Number:</label>
            <input type="text" name="cardNumber" maxlength="16">

            <label>Expiry Date:</label>
            <select name="expiryMonth">
                <option value="">Month</option>
                <option>01</option><option>02</option><option>03</option>
                <option>04</option><option>05</option><option>06</option>
                <option>07</option><option>08</option><option>09</option>
                <option>10</option><option>11</option><option>12</option>
            </select>
            <select name="expiryYear">
                <%
                    int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);
                    for (int y = currentYear; y <= currentYear + 10; y++) {
                %>
                <option><%= y %></option>
                <% } %>
            </select>

            <label>CVV:</label>
            <input type="password" name="cvv" maxlength="3">
        </div>

        <!-- UPI Payment Fields -->
        <div id="upiDetails" class="payment-details">
            <label>UPI ID:</label>
            <input type="text" name="upiId" placeholder="example@upi">
        </div>

        <input type="submit" value="Place Order" class="checkout-btn">
    </form>
<% } else { %>
    <p>Your cart is empty. <a href="index.jsp">Shop Now</a></p>
<% } %>
</div>

</body>
</html>


 
