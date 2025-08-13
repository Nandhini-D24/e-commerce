<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Cookies - Instamart</title>
    <style>
        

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

        body {
            font-family: Arial, sans-serif;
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
      

        h2 {
            margin-left: 20px;
        }
    </style>
</head>
<body>
    <!-- NAVIGATION BAR -->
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

    <h2><center>Fresh Cookies</center></h2>

    <!-- PRODUCT CARDS -->
    <div class="product" data-name="bourbon">
        <img src="images/bourbon.jpg" alt="bourbon" />
        <h4>bourbon</h4>
        <p>Price: ₹20</p>
        <form method="post" action="CartServlet">
            <input type="hidden" name="product" value="bourbon" />
            <input type="hidden" name="price" value="20" />
            <button type="submit">Add to Cart</button>
        </form>
    </div>
    <div class="product" data-name="Oreo">
        <img src="images/oreo.jpg" alt="oreo" />
        <h4>Oreo</h4>
        <p>Price: ₹30</p>
        <form method="post" action="CartServlet">
            <input type="hidden" name="product" value="oreo" />
            <input type="hidden" name="price" value="30" />
            <button type="submit">Add to Cart</button>
        </form>
    </div>

    <div class="product" data-name="dark fanasty">
        <img src="images/dark.jpg" alt="Potato" />
        <h4>dark fanasty</h4>
        <p>Price: ₹30</p>
        <form method="post" action="CartServlet">
            <input type="hidden" name="product" value="dark fanasty" />
            <input type="hidden" name="price" value="30" />
            <button type="submit">Add to Cart</button>
        </form>
    </div>
 <div class="product" data-name="marie gold">
        <img src="images/marie.jpg" alt="marie gold" />
        <h4>marie gold</h4>
        <p>Price: ₹30</p>
        <form method="post" action="CartServlet">
            <input type="hidden" name="product" value="marie gold" />
            <input type="hidden" name="price" value="30" />
            <button type="submit">Add to Cart</button>
        </form>
    </div>
     <div class="product" data-name="milk">
        <img src="images/milk.jpg" alt="Potato" />
        <h4>milk</h4>
        <p>Price: ₹30</p>
        <form method="post" action="CartServlet">
            <input type="hidden" name="product" value="milk" />
            <input type="hidden" name="price" value="30" />
            <button type="submit">Add to Cart</button>
        </form>
    </div>
     <div class="product" data-name="50 50">
        <img src="images/50.jpg" alt="50 50" />
        <h4>50 50</h4>
        <p>Price: ₹30</p>
        <form method="post" action="CartServlet">
            <input type="hidden" name="product" value="50 50" />
            <input type="hidden" name="price" value="30" />
            <button type="submit">Add to Cart</button>
        </form>
    </div>
     


        
    </div>

    <!-- More products can be added here -->

    <!-- JS for search functionality -->
    <script>
        function handleSearch(event) {
            event.preventDefault();

            const query = document.getElementById("nav-search-input").value.toLowerCase();
            const products = document.querySelectorAll(".product");

            products.forEach(product => {
                const name = product.getAttribute("data-name").toLowerCase();
                if (name.includes(query)) {
                    product.style.display = "inline-block";
                } else {
                    product.style.display = "none";
                }
            });

            return false;
        }

        function clearSearch() {
            document.getElementById("nav-search-input").value = "";
            const products = document.querySelectorAll(".product");
            products.forEach(product => {
                product.style.display = "inline-block";
            });
        }
    </script>
    <center><a href="index.jsp" class="back-link">Go to Home</a></center>
</body>
</html>
