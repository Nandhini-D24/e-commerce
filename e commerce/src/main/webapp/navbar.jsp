<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Instamart - Home</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <style>
    body { margin:0; font-family:'Segoe UI',sans-serif; background:#f5f5f5; }
    .banner { text-align:center; background:#f0f0f0; padding:40px 0; }
    .banner h1 { margin:0; font-size:36px; color:green; }
    .products { max-width:1100px; margin:50px auto; display:grid; gap:30px; grid-template-columns:repeat(auto-fit,minmax(220px,1fr)); }
    .card {
      background:#fff; border-radius:12px; overflow:hidden; box-shadow:0 10px 30px rgba(0,0,0,0.08); text-align:center;
      transition:transform .2s;
    }
    .card:hover { transform:scale(1.03); }
    .card img { width:100%; height:160px; object-fit:cover; }
    .card-title { padding:12px; font-size:18px; font-weight:600; background:#27ae60; color:#fff; }
    .footer {
      background:#232f3e; color:#ccc; padding:40px 20px; font-size:14px;
    }
    .footer .cols { display:grid; grid-template-columns:repeat(auto-fit,minmax(150px,1fr)); gap:30px; max-width:1100px; margin:auto; }
    .footer h4 { color:#fff; margin-bottom:10px; }
    .footer a { color:#d5d5d5; text-decoration:none; display:block; margin:4px 0; }
    .back-top { position:fixed; bottom:20px; right:20px; background:#27ae60; color:#fff; border:none; padding:10px 14px; border-radius:6px; cursor:pointer; }
  </style>
</head>
<body>

  <div class="banner">
    <h1>Welcome to Instamart</h1>
    <p>Online Grocery Store</p>
  </div>

  <section class="products">
    <div class="card">
      <a href="vegetables.jsp" style="text-decoration:none; color:inherit;">
        <img src="images/vegetables.webp" alt="Vegetables">
        <div class="card-title">Vegetables</div>
      </a>
    </div>
    <div class="card">
      <a href="fruits.jsp" style="text-decoration:none; color:inherit;">
        <img src="images/fruit.jpg" alt="Fruits">
        <div class="card-title">Fruits</div>
      </a>
    </div>
    <div class="card">
      <a href="cookies.html" style="text-decoration:none; color:inherit;">
        <img src="images/cookies.jpg" alt="Biscuits">
        <div class="card-title">Biscuits</div>
      </a>
    </div>
    <div class="card">
      <a href="icecream.html" style="text-decoration:none; color:inherit;">
        <img src="images/icecream.webp" alt="Ice Cream">
        <div class="card-title">Ice Cream</div>
      </a>
    </div>
    <div class="card">
      <a href="snacks.html" style="text-decoration:none; color:inherit;">
        <img src="images/snacks.jpg" alt="Snacks">
        <div class="card-title">Snacks</div>
      </a>
    </div>
    <div class="card">
      <a href="chocolate.html" style="text-decoration:none; color:inherit;">
        <img src="images/Chocolate.webp" alt="Chocolates">
        <div class="card-title">Chocolates</div>
      </a>
    </div>
  </section>

  <button class="back-top" onclick="window.scrollTo({ top:0, behavior:'smooth' })">Back to Top ↑</button>

  <footer class="footer">
    <div class="cols">
      <div>
        <h4>Get to Know Us</h4>
        <a href="#">About Instamart</a>
        <a href="#">Careers</a>
        <a href="#">Press Releases</a>
      </div>
      <div>
        <h4>Connect</h4>
        <a href="#">Facebook</a>
        <a href="#">Twitter</a>
        <a href="#">Instagram</a>
      </div>
      <div>
        <h4>Make Money</h4>
        <a href="#">Sell on Instamart</a>
        <a href="#">Affiliate</a>
        <a href="#">Advertise</a>
      </div>
      <div>
        <h4>Help</h4>
        <a href="#">Your Account</a>
        <a href="#">Returns</a>
        <a href="#">Support</a>
      </div>
    </div>
    <div style="text-align:center; margin-top:25px;">&copy; 2025 Instamart. All rights reserved.</div>
  </footer>

</body>
</html>

