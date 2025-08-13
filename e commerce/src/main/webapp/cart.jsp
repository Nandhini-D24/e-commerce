<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
 <meta charset="UTF-8" />
  <title>Cart</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      padding: 20px;
      background-color: #f8f9fa;
    }
    h2 {
      color: #333;
    }
    table {
      border-collapse: collapse;
      width: 100%;
      background-color: #fff;
    }
    th, td {
      padding: 12px;
      border: 1px solid #ddd;
      text-align: center;
    }
    th {
      background-color: #007bff;
      color: white;
    }
    tr:nth-child(even) {
      background-color: #f2f2f2;
    }
    button {
      padding: 6px 10px;
      border: none;
      background-color: #007bff;
      color: white;
      cursor: pointer;
      border-radius: 4px;
    }
    button:hover {
      background-color: #0056b3;
    }
    .remove-button {
      background-color: #dc3545;
    }
    .remove-button:hover {
      background-color: #b52a37;
    }
    .total-section {
      margin-top: 20px;
    }
    .action-buttons {
      margin-top: 20px;
    }
    .navbar {
            background-color: #28a745;
            padding: 1em;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar a {
            color: white;
            margin: 0 10px;
            text-decoration: none;
            font-weight: bold;
        }

        .product {
            border: 1px solid #ccc;
            border-radius: 5px;
            padding: 10px;
            margin: 10px;
            display: inline-block;
            width: 200px;
            vertical-align: top;
        }

        .product img {
            width: 100%;
            height: 150px;
        }

        .product button {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 8px;
            cursor: pointer;
        }

             * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }
    .dropdown:hover .dropdown-menu {
  display: block !important;
}
    

    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
    }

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
    function updateQuantity(product, action) {
      let msg = '';
      if (action === 'increase') {
        msg = 'Do you want to increase quantity of "' + product + '"?';
      } else if (action === 'decrease') {
        msg = 'Do you want to decrease quantity of "' + product + '"?';
      }

      if (confirm(msg)) {
        window.location.href = 'cart.jsp?product=' + encodeURIComponent(product) + '&action=' + action;
      }
    }

    function confirmRemove(product) {
      if (confirm('Are you sure you want to remove "' + product + '" from the cart?')) {
        window.location.href = 'cart.jsp?product=' + encodeURIComponent(product) + '&action=remove';
      }
    }
  </script>
</head>
<body>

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
    <a href="cookies.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Cookies</a>
    <a href="icecream.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Ice Cream</a>
    <a href="snacks.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Snacks</a>
    <a href="chocolates.jsp" style="display:block; padding:8px 16px; text-decoration:none; color:#333;">Chocolates</a>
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

  <h2>Your Cart</h2>

  <%
    Map<String, Map<String, Object>> cart = (Map<String, Map<String, Object>>) session.getAttribute("cart");
    String product = request.getParameter("product");
    String action = request.getParameter("action");

    if (cart != null && product != null && action != null && cart.containsKey(product)) {
        Map<String, Object> item = cart.get(product);
        int qty = (int) item.get("quantity");

        if ("increase".equals(action)) {
            item.put("quantity", qty + 1);
        } else if ("decrease".equals(action)) {
            if (qty > 1) {
                item.put("quantity", qty - 1);
            } else {
                cart.remove(product);
            }
        } else if ("remove".equals(action)) {
            cart.remove(product);
        }

        session.setAttribute("cart", cart);
    }

    if (cart == null || cart.isEmpty()) {
  %>
      <p>Your cart is empty!</p>
      <div class="action-buttons">
        <a href="index.jsp"><button>Back to Home</button></a>
      </div>
  <%
    } else {
      int grandTotal = 0;
  %>
    <table>
      <tr>
        <th>Product</th>
        <th>Quantity</th>
        <th>Price</th>
        <th>Total</th>
        <th>Action</th>
      </tr>
      <%
        for (Map.Entry<String, Map<String, Object>> entry : cart.entrySet()) {
            String name = entry.getKey();
            Map<String, Object> details = entry.getValue();
            int price = (int) details.get("price");
            int qty = (int) details.get("quantity");
            int total = price * qty;
            grandTotal += total;
      %>
        <tr>
          <td><%= name %></td>
          <td>
            <%= qty %>
            <button onclick="updateQuantity('<%= name %>', 'increase')">+</button>
            <button onclick="updateQuantity('<%= name %>', 'decrease')">-</button>
          </td>
          <td>₹<%= price %></td>
          <td>₹<%= total %></td>
          <td>
            <button class="remove-button" onclick="confirmRemove('<%= name %>')">Remove</button>
          </td>
        </tr>
      <%
        }
      %>
    </table>

    <div class="total-section">
      <h3>Grand Total: ₹<%= grandTotal %></h3>
    </div>

    <div class="action-buttons">
      <a href="index.jsp"><button>Back to Home</button></a>
      <a href="checkout.jsp"><button>Checkout</button></a>
    </div>
    <center><a href="index.jsp" class="back-link">Go to Home</a></center>
    
  <%
    }
  %>
</body>
</html>









