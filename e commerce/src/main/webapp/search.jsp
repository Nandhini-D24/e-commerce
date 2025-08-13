<%@ page import="java.util.*, java.util.stream.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String username = (String) session.getAttribute("username");
%>
<%
    String query = request.getParameter("query");
    Map<String, Map<String, Object>> products = new HashMap<>();

    // Sample product data
    Map<String, Object> carrot = new HashMap<>();
    carrot.put("price", 25);
    carrot.put("image", "images/carrot.jpg");

    Map<String, Object> orange = new HashMap<>();
    orange.put("price", 30);
    orange.put("image", "images/orange.jpg");

    Map<String, Object> oreo = new HashMap<>();
    oreo.put("price", 20);
    oreo.put("image", "images/oreo.jpg");

    Map<String, Object> tomato = new HashMap<>();
    tomato.put("price", 15);
    tomato.put("image", "images/tomato.jpg");
    Map<String, Object> onion = new HashMap<>();
    onion.put("price", 15);
    onion.put("image", "images/onion.jpg");
    Map<String, Object> brinjal = new HashMap<>();
    brinjal.put("price", 15);
    brinjal.put("image", "images/brinjal.jpg");
    Map<String, Object> beans = new HashMap<>();
    beans.put("price", 15);
    beans.put("image", "images/beans.jpg");
  
    Map<String, Object> milk = new HashMap<>();
    milk.put("price", 15);
    milk.put("image", "images/milk.jpg");
    Map<String, Object> apple = new HashMap<>();
    apple.put("price", 15);
    apple.put("image", "images/apple.jpg");
    Map<String, Object> pomogranate = new HashMap<>();
    pomogranate.put("price", 15);
    pomogranate.put("image", "images/pomo.jpg");







    products.put("Carrot", carrot);
 
    products.put("Oreo", oreo);
    products.put("brinjal", brinjal);
    products.put("milk", milk);
    products.put("beans", beans);
    products.put("onion", onion);
    List<String> matchedProducts = new ArrayList<>();

    if (query != null && !query.trim().isEmpty()) {
        String lowerQuery = query.trim().toLowerCase();
        for (String productName : products.keySet()) {
            if (productName.toLowerCase().startsWith(lowerQuery)) {
                matchedProducts.add(productName);
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <style>
        .product {
            border: 1px solid #ccc;
            padding: 10px;
            margin: 10px;
            display: inline-block;
            width: 150px;
            text-align: center;
            border-radius: 10px;
        }
        .product img {
            width: 100px;
            height: 100px;
        }
        .back-link {
      display:inline-block;
      margin-top:20px;
      padding:10px 20px;
      background: #4CAF50;
      color:#fff;
      text-decoration:none;
      border-radius:25px;
      transition:background .3s;
    }
    .back-link:hover { background:#388E3C; }
     :root { --green:#27ae60; --bg:#f0f7fc; --radius:12px; }
    * { box-sizing:border-box; }
    body {
      margin:0;
      font-family:'Segoe UI',system-ui,-apple-system,BlinkMacSystemFont,sans-serif;
      background: var(--bg);
    }
    /* Navbar */
    .site-nav {
      background:#fff;
      display:flex;
      flex-wrap:wrap;
      justify-content:space-between;
      align-items:center;
      padding:10px 25px;
      position:sticky;
      top:0;
      z-index:1000;
      box-shadow:0 2px 8px rgba(0,0,0,0.08);
      gap:8px;
      font-size:14px;
    }
    .nav-left, .nav-right { display:flex; align-items:center; gap:16px; flex-wrap:wrap; }
    .brand { font-weight:700; font-size:22px; color: var(--green); text-decoration:none; margin-right:8px; }
    .nav-link { text-decoration:none; color:#333; padding:6px 10px; border-radius:6px; position:relative; }
    .nav-link:hover { background:#f0f0f0; color: var(--green); }
    .dropdown { position:relative; }
    .dropdown-toggle { cursor:pointer; }
    .dropdown-menu {
      display:none;
      position:absolute;
      top:100%;
      left:0;
      background:#fff;
      border:1px solid #ccc;
      border-radius:6px;
      padding:6px 0;
      box-shadow:0 8px 24px rgba(0,0,0,0.1);
      min-width:160px;
      z-index:1001;
    }
    .dropdown-menu a {
      display:block;
      padding:8px 16px;
      text-decoration:none;
      color:#333;
      font-size:13px;
    }
    .dropdown-menu a:hover { background:#f5f5f5; color: var(--green); }
    .search-wrapper { position:relative; }
    .search-input {
      padding:6px 12px;
      border:1px solid #ccc;
      border-radius:6px;
      font-size:14px;
      width:180px;
    }
    .search-btn {
      margin-left:4px;
      padding:6px 12px;
      background: var(--green);
      color:#fff;
      border:none;
      border-radius:6px;
      cursor:pointer;
      font-size:14px;
    }
    .suggestions {
      position:absolute;
      top:36px;
      left:0;
      right:0;
      background:#fff;
      border:1px solid #ccc;
      border-radius:6px;
      box-shadow:0 6px 18px rgba(0,0,0,0.1);
      max-height:200px;
      overflow:auto;
      z-index:1002;
      display:none;
      font-size:14px;
    }
    .back-link {
      display:inline-block;
      margin-top:20px;
      padding:10px 20px;
      background: #4CAF50;
      color:#fff;
      text-decoration:none;
      border-radius:25px;
      transition:background .3s;
    }
    .back-link:hover { background:#388E3C; }
    .suggestions div { padding:8px 12px; cursor:pointer; }
    .suggestions div:hover { background:#f0f0f0; }
    </style>
</head>
<body>
    <h2>Search Results for "<%= query %>"</h2>
     <nav class="site-nav" aria-label="main navigation">
    <div class="nav-left">
      <a href="index.jsp" class="brand" style="font-weight:700; font-size:22px; color: var(--green); text-decoration:none; margin-right:8px;">Instamart</a>
      <div class="dropdown">
        <div class="dropdown-toggle nav-link" style="padding:6px 10px; border-radius:6px;">All Products ▾</div>
        <div class="dropdown-menu">
          <a href="vegetables.jsp">Vegetables</a>
          <a href="fruits.jsp">Fruits</a>
          <a href="cookies.html">Biscuits</a>
          <a href="icecream.html">Ice Cream</a>
          <a href="snacks.html">Snacks</a>
        </div>
      </div>
      <a href="about.jsp" class="nav-link">About 📢</a>
      <a href="contact.jsp" class="nav-link">Contact 📞</a>
    </div>
    <div class="nav-right">
      <div class="search-wrapper">
        <form id="nav-search-form" style="display:flex;" onsubmit="return handleSearch(event);">
          <input type="text" id="nav-search-input" class="search-input" placeholder="Search products..." autocomplete="off">
          <button type="submit" class="search-btn">Search</button>
        </form>
        <div id="nav-suggestions" class="suggestions"></div>
      </div>
      <% if (username != null) { %>
        <div class="nav-link" style="pointer-events:none;">Hi, <%= username %></div>
        <a href="profile.jsp" class="nav-link">Profile 👤</a>
      <% } else { %>
        <a href="login.html" class="nav-link">Login 🔐</a>
        <a href="register.html" class="nav-link">Register ✍🏻</a>
      <% } %>
      <a href="cart.jsp" class="nav-link">Cart 🛒</a>
      
    </div>
  </nav>
    
    <%
        if (matchedProducts.isEmpty()) {
    %>
        <p>No products found starting with "<%= query %>"</p>
    <%
        } else {
            for (String productName : matchedProducts) {
                Map<String, Object> details = products.get(productName);
    %>
        <div class="product">
            <img src="<%= details.get("image") %>" alt="<%= productName %>"><br>
            <strong><%= productName %></strong><br>
            ₹<%= details.get("price") %><br>
                    </div>
    <%
            }
        }
    %>
    <script>
  // Show dropdown menu on mouse enter, hide on mouse leave
  document.querySelectorAll('.dropdown').forEach(dropdown => {
    dropdown.addEventListener('mouseenter', () => {
      dropdown.querySelector('.dropdown-menu').style.display = 'block';
    });
    dropdown.addEventListener('mouseleave', () => {
      dropdown.querySelector('.dropdown-menu').style.display = 'none';
    });
  });
</script>
    
    <center><a href="index.jsp" class="back-link">Go to Home</a></center>
</body>
</html>

