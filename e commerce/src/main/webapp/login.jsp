<!DOCTYPE html>
<html>
<head>
  <title>Login - Instamart</title>
  <script>
    // JavaScript function to display success message
    function showSuccessMessage() {
      const urlParams = new URLSearchParams(window.location.search);
      if (urlParams.get('msg') === 'registered') {
        const message = document.createElement('p');
        message.textContent = '✅ Registered successfully. Please log in.';
        message.style.color = 'green';
        message.style.fontWeight = 'bold';
        document.getElementById('messageContainer').appendChild(message);
      }
    }

    window.onload = showSuccessMessage;
  </script>
</head>
<body>


</body>
</html>
