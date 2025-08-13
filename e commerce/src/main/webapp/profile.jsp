<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String username = (String) session.getAttribute("username");
  String email = (String) session.getAttribute("email");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>User Profile</title>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <style>
    :root { --green:#27ae60; }
    * { box-sizing:border-box; }
    body {
      margin:0;
      font-family:'Segoe UI',sans-serif;
      background: linear-gradient(to right, #74ebd5, #acb6e5);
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
    
    .profile-box {
      background:#fff;
      padding:40px;
      border-radius:15px;
      box-shadow:0 10px 25px rgba(0,0,0,0.2);
      text-align:center;
      width:350px;
      margin:80px auto;
    }
    .profile-icon { font-size:50px; color:#4CAF50; margin-bottom:20px; }
    .profile-box h2 { margin:0 0 15px; }
    .profile-info { font-size:18px; color:#555; margin:10px 0; }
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
    .search-wrapper { position:relative; }
    .search-input { padding:6px 12px; border:1px solid #ccc; border-radius:6px; width:160px; }
    .search-btn { margin-left:4px; padding:6px 12px; background:#27ae60; color:#fff; border:none; border-radius:6px; cursor:pointer; }
    .suggestions {
      position:absolute; top:36px; left:0; right:0;
      background:#fff; border:1px solid #ccc; border-radius:6px;
      box-shadow:0 6px 18px rgba(0,0,0,0.1); max-height:180px;
      overflow:auto; display:none; z-index:1002; font-size:14px;
    }
    .suggestions div { padding:8px 12px; cursor:pointer; }
    .suggestions div:hover { background:#f0f0f0; }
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
  

  <div class="profile-box" role="region" aria-label="User profile">
    <div class="profile-icon">👤</div>
    <h2>Welcome, <%= username != null ? username : "Guest" %>!</h2>
    <div class="profile-info"><strong>Name:</strong> <%= username != null ? username : "-" %></div>
    <div class="profile-info"><strong>Email:</strong> <%= email != null ? email : "-" %></div>
    <a href="index.jsp" class="back-link">Go to Home</a>
  </div>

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

    // search routing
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
      showSuggestions(suggestions.slice(0,6));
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
