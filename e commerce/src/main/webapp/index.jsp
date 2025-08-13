<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
  
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Instamart - Online Grocery Store</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    /* [KEEP ALL YOUR CSS STYLES HERE UNCHANGED] */
    /* For brevity, not repeated. Your full CSS from earlier stays the same. */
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

    .banner-container {
      width: 100%;
      background-color: #f0f0f0;
      position: relative;
      text-align: center;
    }

    .banner-image {
  width: 100vw;     /* Full width */
  height: auto;     /* Maintain aspect ratio */
  max-height:400px; /* Limits the vertical size */
  display: block;
  margin: 0 auto;
}


    .welcome-text {
  font-size: 32px;
  font-weight: bold;
  color: green;
  background: #e8f5e9;
  padding: 20px;
  text-align: center;
  border-radius: 0 0 12px 12px;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
}


    .our-products {
      padding: 60px 20px;
      background-color: #f5f5f5;
      text-align: center;
    }

    .our-products h2 {
      font-size: 36px;
      margin-bottom: 40px;
      color: #2d2d2d;
      text-transform: uppercase;
      letter-spacing: 2px;
    }

    .product-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 30px;
      max-width: 1100px;
      margin: auto;
    }

    .product-card {
      background-color: #fff;
      border-radius: 12px;
      box-shadow: 0 8px 18px rgba(0, 0, 0, 0.1);
      overflow: hidden;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .product-card:hover {
      transform: scale(1.05);
      box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
    }

    .product-card img {
      width: 100%;
      height: 180px;
      object-fit: cover;
    }

    .product-card h3 {
  font-size: 22px;
  padding: 15px 0;
  color: #fff; /* changed to white */
  background-color: green;
  margin: 0;
  text-transform: uppercase;
}
.product-card h3 {
  color: #fff !important;
}

    .back-to-top {
      position: fixed;
      bottom: 20px;
      right: 20px;
      background: #27ae60;
      color: white;
      border: none;
      padding: 10px 15px;
      border-radius: 5px;
      cursor: pointer;
      font-size: 14px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.2);
    }

    .footer {
      background-color: #232f3e;
      color: white;
      padding: 40px 20px 20px;
      font-family: Arial, sans-serif;
    }

    .footer-top {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 40px;
      max-width: 1200px;
      margin: auto;
      padding-bottom: 30px;
      border-bottom: 1px solid #3a4553;
    }

    .footer-column h4 {
      font-size: 16px;
      margin-bottom: 15px;
      color: #ffffff;
    }

    .footer-column ul {
      list-style: none;
      padding: 0;
    }

    .footer-column ul li {
      margin-bottom: 10px;
    }

    .footer-column ul li a {
      text-decoration: none;
      color: #d5d5d5;
      font-size: 14px;
    }

    .footer-column ul li a:hover {
      color: #ffffff;
      text-decoration: underline;
    }

    .footer-bottom {
      text-align: center;
      margin-top: 20px;
      font-size: 14px;
      color: #ccc;
    }
    /* Gift Box Button */
.gift-box {
  position: fixed;
  bottom: 80px;
  right: 20px;
  font-size: 30px;
  background-color: gold;
  border: none;
  border-radius: 50%;
  padding: 10px;
  cursor: pointer;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
  z-index: 1000;
}

/* Popup Styling */
.popup {
  position: fixed;
  bottom: 130px;
  right: 20px;
  background-color: #fff3cd;
  color: #856404;
  padding: 15px 20px;
  border: 2px solid #ffeeba;
  border-radius: 8px;
  font-size: 16px;
  display: none;
  z-index: 1000;
}
 .emoji {
            font-size: 50px;
            margin-bottom: 10px;
        }
  </style>
  
</head>
<body>

    

  <!-- Navigation -->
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


  <!-- Banner with Welcome Text -->
  <div class="banner-container">
    <div class="welcome-text"><i>Welcome to Instamart</i></div>
    <img src="images/del.webp" alt="Instamart Banner" class="banner-image">
  </div>
  
  <!-- Gift Box Button -->
  <button id="giftBoxBtn" class="gift-box">🎁</button>

  <!-- Offer Popup -->
  <div id="offerPopup" class="popup">
    <p>🎉 Crackers Offer! Get <strong>15% OFF</strong> now!</p>
  </div>

  <!-- Our Products Section -->
  <section class="our-products">
    <h2>Our Products</h2>
    <div class="product-grid">
      <div class="product-card">
        <a href="vegetables.jsp">
          <img src="images/vegetables.webp" alt="Vegetables">
          <h3>VEGETABLES</h3>
        </a>
      </div>
      <div class="product-card">
        <a href="fruits.jsp">
          <img src="images/fruit.jpg" alt="Fruits">
          <h3>FRUITS</h3>
        </a>
      </div>
      <div class="product-card">
        <a href="cookies.jsp">
          <img src="images/cookies.jpg" alt="Cookies">
          <h3>COOKIES</h3>
        </a>
      </div>
      <div class="product-card">
        <a href="icecream.jsp">
          <img src="images/icecream.webp" alt="Ice Cream">
          <h3>ICE CREAM</h3>
        </a>
      </div>
      <div class="product-card">
        <a href="snacks.jsp">
          <img src="images/snacks.jpg" alt="Snacks">
          <h3>SNACKS</h3>
        </a>
      </div>
      <div class="product-card">
        <a href="chocolates.jsp">
          <img src="images/Chocolate.webp" alt="Chocolates">
          <h3>CHOCOLATES</h3>
        </a>
      </div>
    </div>
  </section>

  <!-- Back to Top Button -->
  <button class="back-to-top" onclick="window.scrollTo({ top: 0, behavior: 'smooth' });">Back to Top ↑</button>

  <!-- Footer -->
  <footer class="footer">
    <div class="footer-top">
      <div class="footer-column">
        <h4>Get to Know Us</h4>
        <ul>
          <li><a href="#">About Instamart</a></li>
          <li><a href="#">Careers</a></li>
          <li><a href="#">Press Releases</a></li>
          <li><a href="#">Instamart Science</a></li>
        </ul>
      </div>
      <div class="footer-column">
        <h4>Connect with Us</h4>
        <ul>
          <li><a href="#">Facebook</a></li>
          <li><a href="#">Twitter</a></li>
          <li><a href="#">Instagram</a></li>
        </ul>
      </div>
      <div class="footer-column">
        <h4>Make Money with Us</h4>
        <ul>
          <li><a href="#">Sell on Instamart</a></li>
          <li><a href="#">Affiliate Program</a></li>
          <li><a href="#">Advertise Your Products</a></li>
          <li><a href="#">Supply to Instamart</a></li>
        </ul>
      </div>
      <div class="footer-column">
        <h4>Let Us Help You</h4>
        <ul>
          <li><a href="#">Your Account</a></li>
          <li><a href="#">Returns Centre</a></li>
          <li><a href="#">Customer Support</a></li>
          <li><a href="#">App Download</a></li>
        </ul>
      </div>
    </div>
    <div class="footer-bottom">
      <p>&copy; 2025 Instamart. All rights reserved.</p>
    </div>
  </footer>

  <script>
    const giftBoxBtn = document.getElementById("giftBoxBtn");
    const offerPopup = document.getElementById("offerPopup");

    giftBoxBtn.addEventListener("click", function () {
      offerPopup.style.display = "block";
      setTimeout(() => {
        offerPopup.style.display = "none";
      }, 3000);
    });

  </script>
<script>
  // product -> destination mapping
  const productMap = {
    "carrot": "search.jsp",
    "beans": "search.jsp",
    "potato": "search.jsp",
    "tomato": "search.jsp",
    "onion": "search.jsp",
    "brinjal": "search.jsp",
    "mango": "search.jsp",
    "apple": "search.jsp",
    "banana": "search.jsp",
    "blueberry": "search.jsp",
    "guava": "search.jsp",
    "pomegranate": "search.jsp",
    "50 50": "search.jsp",
    "milk": "search.jsp",
    "marie gold": "search.jsp",
    "bourbon": "search.jsp",
    "dark fantasy": "search.jsp",
    "oreo": "search.jsp",
    "vanilla": "search.jsp",
    "spiral": "search.jsp",
    "pista": "search.jsp",
    "kulfi": "search.jsp",
    "cassata": "search.jsp",
    "trio ice cream": "search.jsp",
    "dairy milk": "search.jsp",
    "5 star": "search.jsp",
    "ferrero": "search.jsp",
    "lollipop": "search.jsp",
    "kit kat": "search.jsp",
    "snickers": "search.jsp",
    "samosa": "search.jsp",
    "vada pav": "search.jsp",
    "mixture": "search.jsp",
    "pani poori": "search.jsp",
    "sandwich": "search.jsp",
    "bun with butter and jam": "search.jsp"
  };

  const normalize = s => s.trim().toLowerCase();
  const keys = Object.keys(productMap);
  const input = document.getElementById("nav-search-input");
  const form = document.getElementById("nav-search-form");
  const suggestionsEl = document.getElementById("nav-suggestions");

  function closeSuggestions() {
    suggestionsEl.style.display = "none";
    suggestionsEl.innerHTML = "";
  }

  function showSuggestions(list) {
    suggestionsEl.innerHTML = "";
    if (!list.length) {
      closeSuggestions();
      return;
    }
    list.forEach(term => {
      const div = document.createElement("div");
      div.textContent = term;
      div.style.padding = "8px 12px";
      div.style.cursor = "pointer";
      div.style.borderBottom = "1px solid #eee";
      div.addEventListener("mousedown", e => {
        e.preventDefault();
        navigateTo(term);
      });
      div.addEventListener("mouseover", () => { div.style.background = "#f0f0f0"; });
      div.addEventListener("mouseout", () => { div.style.background = ""; });
      suggestionsEl.appendChild(div);
    });
    suggestionsEl.style.display = "block";
  }

  function findTarget(query) {
    const q = normalize(query);
    if (!q) return null;

    if (productMap[q]) return productMap[q]; // exact

    // if single character, match any containing
    if (q.length === 1) {
      const contains = keys.filter(k => normalize(k).includes(q));
      if (contains.length) return productMap[contains[0]];
    }

    // prefix matches
    const prefix = keys.filter(k => normalize(k).startsWith(q));
    if (prefix.length) return productMap[prefix[0]];

    // fallback: contains
    const includes = keys.filter(k => normalize(k).includes(q));
    if (includes.length) return productMap[includes[0]];

    return null;
  }

  function getSuggestionList(q) {
    const val = normalize(q);
    if (!val) return [];
    if (val.length === 1) {
      return keys.filter(k => normalize(k).includes(val));
    }
    const prefix = keys.filter(k => normalize(k).startsWith(val));
    const includes = keys.filter(k => !normalize(k).startsWith(val) && normalize(k).includes(val));
    return [...prefix, ...includes];
  }

  function navigateTo(raw) {
    const target = findTarget(raw);
    if (target) {
      window.location.href = target;
    } else {
      alert("No products found");
    }
  }

  input.addEventListener("input", () => {
    const suggestions = getSuggestionList(input.value).slice(0, 8);
    showSuggestions(suggestions);
  });

  input.addEventListener("keydown", e => {
    if (e.key === "Enter") {
      e.preventDefault();
      navigateTo(input.value);
      closeSuggestions();
    } else if (e.key === "Escape") {
      closeSuggestions();
    }
  });

  form.addEventListener("submit", function(e) {
    e.preventDefault();
    navigateTo(input.value);
    closeSuggestions();
  });

  document.addEventListener("click", function(e) {
    if (!suggestionsEl.contains(e.target) && e.target !== input) {
      closeSuggestions();
    }
  });
</script>


</body>
</html>

