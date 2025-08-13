<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Contact Us - Instamart</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <!-- EmailJS SDK -->
  <script type="text/javascript" src="https://cdn.jsdelivr.net/npm/@emailjs/browser@4/dist/email.min.js"></script>
  <script type="text/javascript">
    emailjs.init("9kqMMfA3JKSEvtBC2");
  </script>
  <style>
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

    /* Contact card */
    .page-wrapper {
      padding:30px 15px;
      max-width:1000px;
      margin:30px auto 60px;
    }
    .card {
      display:flex;
      flex-wrap:wrap;
      gap:30px;
      background:#fff;
      border-radius:16px;
      overflow:hidden;
      box-shadow:0 20px 40px -10px rgba(33,150,243,0.2);
    }
    .info {
      flex:1 1 320px;
      padding:30px 25px;
      background: linear-gradient(135deg,#74ebd5,#acb6e5);
      color:#fff;
      display:flex;
      flex-direction:column;
      justify-content:center;
      min-width:260px;
      border-right:1px solid rgba(255,255,255,0.2);
    }
    .info h2 { margin:0 0 10px; font-size:26px; line-height:1.1; }
    .info p { margin:6px 0; font-size:14px; }
    .form-wrapper {
      flex:1 1 500px;
      padding:35px 30px;
      position:relative;
    }
    .form-wrapper h1 { margin-top:0; font-size:26px; color:#1f496e; }
    .sub { font-size:14px; margin:6px 0 20px; color:#555; }
    label {
      display:block;
      font-size:13px;
      font-weight:600;
      margin-bottom:6px;
    }
    input, textarea {
      width:100%;
      padding:12px 14px;
      border:1px solid #cbd5e1;
      border-radius:8px;
      font-size:15px;
      resize: vertical;
      outline:none;
      transition:0.2s;
    }
    input:focus, textarea:focus {
      border-color: var(--green);
      box-shadow: 0 0 0 3px rgba(39,174,96,0.25);
    }
    button {
      background: var(--green);
      color:#fff;
      border:none;
      padding:14px 20px;
      border-radius:8px;
      cursor:pointer;
      font-weight:600;
      width:100%;
      font-size:16px;
      display:flex;
      align-items:center;
      justify-content:center;
      gap:6px;
    }
    .small { font-size:12px; color:#666; margin-top:8px; text-align:center; }
    .alert {
      padding:14px 18px;
      border-radius:8px;
      margin-bottom:16px;
      font-weight:600;
      display:flex;
      align-items:center;
      gap:10px;
    }
    .success { background:#d4edda; color:#155724; border:1px solid #c3e6cb; }
    .error { background:#f8d7da; color:#842029; border:1px solid #f5c2c7; }
    .hidden { display:none; }
    @media (max-width:900px){
      .card { flex-direction:column; }
      .info { border-right:none; }
    }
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
  

  <!-- Contact card -->
  <div class="page-wrapper">
    <div class="card" aria-label="Contact form card">
      <div class="info" aria-hidden="true">
        <h2>Let's Do Business,<br>the Easy Way.</h2>
        <p>Our mission is to “make doing business easy” and democratize business opportunities for all!</p>
        <p>Have a question, idea or partnership? Write to us—fast response guaranteed.</p>
      </div>

      <div class="form-wrapper">
        <h1>Contact Us</h1>
        <p class="sub">Fill in and we’ll get back to you. Your message goes directly to the team.</p>

        <!-- feedback messages -->
        <div id="success-msg" class="alert success hidden">
          ✅ Message sent successfully!
        </div>
        <div id="error-msg" class="alert error hidden">
          ❌ Failed to send message. Please try again.
        </div>

        <form id="contact-form" onsubmit="sendMail(event)">
          <div>
            <label for="name">Name</label>
            <input type="text" name="name" id="name" placeholder="Your full name" required>
          </div>
          <div style="margin-top:12px;">
            <label for="email">Email</label>
            <input type="email" name="email" id="email" placeholder="you@example.com" required>
          </div>
          <div style="margin-top:12px;">
            <label for="message">Message</label>
            <textarea name="message" id="message" placeholder="Write your message..." required></textarea>
          </div>
          <div style="margin-top:16px;">
            <button type="submit" id="send-btn">
              <span id="btn-text">📩 Send Message</span>
              <span id="spinner" style="display:none;">⏳</span>
            </button>
          </div>
          <div class="small">You will receive a reply at the email you provide.</div>
        </form>
      </div>
    </div>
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

    // search map & suggestions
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

    // EmailJS send
    async function sendMail(e) {
      e.preventDefault();
      const successEl = document.getElementById("success-msg");
      const errorEl = document.getElementById("error-msg");
      successEl.classList.add("hidden");
      errorEl.classList.add("hidden");

      const name = document.getElementById("name").value.trim();
      const email = document.getElementById("email").value.trim();
      const message = document.getElementById("message").value.trim();
      const sendBtn = document.getElementById("send-btn");
      const btnText = document.getElementById("btn-text");
      const spinner = document.getElementById("spinner");

      if (!name || !email || !message) {
        errorEl.textContent = "❌ All fields are required.";
        errorEl.classList.remove("hidden");
        return;
      }

      sendBtn.disabled = true;
      btnText.textContent = "Sending...";
      spinner.style.display = "inline";

      const templateParams = { name, email, message };

      try {
        await emailjs.send("service_wbsfqxa", "template_1n0etut", templateParams);
        successEl.classList.remove("hidden");
        document.getElementById("contact-form").reset();
      } catch (err) {
        console.error("EmailJS send error:", err);
        errorEl.textContent = "❌ Failed to send message. Please try again.";
        errorEl.classList.remove("hidden");
      } finally {
        sendBtn.disabled = false;
        btnText.textContent = "📩 Send Message";
        spinner.style.display = "none";
      }
    }
  </script>

</body>
</html>


