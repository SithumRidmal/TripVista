<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin Login</title>
  <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/admin/images/logo3.png">
  <link rel="stylesheet" href="css/admin-login.css" />
  <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
</head>
    
<body>
  <div class="form-container">
    <a href="${pageContext.request.contextPath}/user/login.jsp" class="back-link"><i class='bx bx-arrow-back'></i> Back</a>
    
    <form action="${pageContext.request.contextPath}/admin/login" method="POST" class="admin-form">
      <h2>Admin Login</h2>

      <div class="input-group">
        <i class='bx bxs-envelope icon-left'></i>
        <input type="text" id="email" name="email" placeholder="Email" required>
      </div>

      <div class="input-group">
        <i class='bx bxs-lock-alt icon-left'></i>
        <input type="password" id="password" name="password" placeholder="Password" required>
        <i class='bx bx-show password-toggle' onclick="togglePassword()"></i>
      </div>
      
      <!-- Display error message if login fails -->
		<% String error = (String) session.getAttribute("error"); 
		   if (error != null) {
		       session.removeAttribute("error");
		%>
		  <div class="error-message" style="color: red; margin-bottom: 1rem;">
		    <%= error %>
		  </div>
		<% } %>

      <div class="forgot-link">
        <a href="#">Forgot Password?</a>
      </div>

      <button type="submit" class="btn-submit">Login</button>

    </form>
  </div>

  <script>
    function togglePassword() {
      const passwordInput = document.getElementById('password');
      const icon = document.querySelector('.password-toggle');
      if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        icon.classList.remove('bx-show');
        icon.classList.add('bx-hide');
      } else {
        passwordInput.type = 'password';
        icon.classList.remove('bx-hide');
        icon.classList.add('bx-show');
      }
    }
  </script>
</body>
</html>
