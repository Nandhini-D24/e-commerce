<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f0f4f8, #d9e2ec);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .success-card {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            text-align: center;
            animation: fadeIn 0.6s ease-in-out;
            max-width: 400px;
            width: 90%;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-15px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .icon {
            font-size: 60px;
            color: #28a745;
            margin-bottom: 15px;
        }
        h2 {
            color: #333;
            margin-bottom: 10px;
        }
        p {
            color: #555;
            margin-bottom: 25px;
            font-size: 16px;
        }
        a {
            display: inline-block;
            text-decoration: none;
            color: white;
            background: #28a745;
            padding: 12px 24px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            transition: background 0.2s ease;
        }
        a:hover {
            background: #218838;
        }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="icon">✅</div>
        <h2>Your order has been placed successfully!</h2>
        <p>Thank you for shopping with Instamart. We’ll process your order shortly.</p>
        <a href="index.jsp">Continue Shopping</a>
    </div>
</body>
</html>
