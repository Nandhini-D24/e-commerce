<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>About Us - Instamart</title>
  <style>
    :root { --green:#27ae60; }
    * { box-sizing:border-box; }
    body {
      margin:0;
      font-family:'Segoe UI',sans-serif;
      background:#f4f4f4;
      color:#333;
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

    /* About content */
    header {
      background: var(--green);
      color: white;
      padding: 20px 0;
      text-align: center;
    }
    .container {
      padding: 40px 60px;
      background-color: white;
      margin: 40px auto;
      max-width: 900px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      border-radius: 10px;
    }
    h2 { color: var(--green); margin-top:0; }
    p { line-height:1.7; font-size:17px; }
  </style>
</head>
<body>

  <!-- Navbar -->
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
  
  <!-- Page header -->
  <header>
    <h1>About Us</h1>
  </header>

  <div class="container">
    <h2>Let's Do Business, the Easy Way</h2>
    <p>
      Our mission is to <strong>"make doing business easy"</strong> and democratize business opportunities for all!
      Whether you're a budding entrepreneur, a seasoned seller, or a customer looking for trusted products and services,
      we aim to make every interaction smooth, fast, and meaningful.
    </p>

    <p>
      We are committed to empowering local businesses, enabling digital storefronts, and ensuring seamless shopping and selling
      experiences. With a user-first approach, innovation at our core, and integrity as our foundation,
      we're building a future where anyone can thrive.
    </p>

    <p>
      Thank you for being a part of our journey. Let’s build better businesses, together.
    </p>
  </div>
<center><a href="index.jsp" class="back-link">Go to Home</a></center>

  <script>
    // dropdown hover
    document.querySelectorAll('.dropdown').forEach(d => {
      d.addEventListener('mouseenter', () => {
        d.querySelector('.dropdown-menu').style.display = 'block';
      });
      d.addEventListener('mouseleave', () => {
        d.querySelector('.dropdown-menu').style.display = 'none';
      });
    });

    // search map and behavior
    const productMap = {
      carrot: 'vegetables.jsp',
      beans: 'vegetables.jsp',
      potato: 'vegetables.jsp',
      tomato: 'vegetables.jsp',
      onion: 'vegetables.jsp',
      brinjal: 'vegetables.jsp',
      mango: 'fruits.jsp',
      apple: 'fruits.jsp',
      banana: 'fruits.jsp'
    };
    const normalize = s => s.trim().toLowerCase();
    const input = document.getElementById('nav-search-input');
    const suggestionsEl = document.getElementById('nav-suggestions');

    function closeSuggestions() {
      suggestionsEl.style.display = 'none';
      suggestionsEl.innerHTML = '';
    }
    function showSuggestions(list) {
      suggestionsEl.innerHTML = '';
      if (!list.length) { closeSuggestions(); return; }
      list.forEach(term => {
        const div = document.createElement('div');
        div.textContent = term;
        div.addEventListener('mousedown', e => {
          e.preventDefault();
          navigateTo(term);
        });
        suggestionsEl.appendChild(div);
      });
      suggestionsEl.style.display = 'block';
    }

    input.addEventListener('input', () => {
      const val = normalize(input.value);
      if (!val) { closeSuggestions(); return; }
      let suggestions = [];
      if (val.length === 1) {
        suggestions = Object.keys(productMap).filter(k => k.startsWith(val));
      } else {
        const prefix = Object.keys(productMap).filter(k => k.startsWith(val));
        const includes = Object.keys(productMap).filter(k => !k.startsWith(val) && k.includes(val));
        suggestions = [...prefix, ...includes];
      }
      showSuggestions(suggestions.slice(0, 6));
    });

    input.addEventListener('keydown', e => {
      if (e.key === 'Escape') closeSuggestions();
      if (e.key === 'Enter') {
        e.preventDefault();
        navigateTo(input.value);
        closeSuggestions();
      }
    });

    document.addEventListener('click', e => {
      if (!suggestionsEl.contains(e.target) && e.target !== input) closeSuggestions();
    });

    function navigateTo(raw) {
      const q = normalize(raw);
      if (productMap[q]) {
        window.location.href = productMap[q];
      } else {
        alert('No products found');
      }
    }

    function handleSearch(e) {
      e.preventDefault();
      navigateTo(input.value);
      closeSuggestions();
      return false;
    }
  </script>
</body>
</html>



