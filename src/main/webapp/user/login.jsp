<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
 <div class="page-container">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>login Page</title>
    <link rel="stylesheet" href="css/login.css">
    <!-- Add this to your <head> section -->
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    
	<script>

	<%
	    String errorMessage = (String) session.getAttribute("errorMessage");
	    if (errorMessage != null) {
	%>
	    alert("<%= errorMessage %>");
	<%
	        session.removeAttribute("errorMessage"); // clears it after showing
	    }
	    
	    String successMessage = (String) session.getAttribute("successMessage");
	    if (successMessage != null) {
	%>
	    alert("<%= successMessage %>");
	<%
	        session.removeAttribute("successMessage");
	    }
	%>

	</script>
    <script src="scripts/login_validations.js"></script>
</head>
<body>

<div class="login-page">
 <!-- Navigation Bar -->
        <header class="header">
        	<div class="logo">
    			<img src="${pageContext.request.contextPath}/user/images/logo3.png" alt="TripVista Logo" class="logo-img" />
    				TripVista
 			</div>
            <nav class="navbar">
                <div class="nav-links">
                    <button class="nav-btn" onclick="location.href='Home'">Home</button>
                    <span class="separator">/</span>
                    <button class="nav-btn">Browse Tours</button>
                    <span class="separator">/</span>
                    <button class="nav-btn" onclick = "location.href = 'dashboard.jsp'">Account</button>
                </div>
            </nav>
        </header>

 <!-- Content Section -->
        <div class="content">
            <!-- login Form Section -->
            <div class="login-section">
                <div class="login-card">
                    <h2>LOG IN</h2>
                    <form action = "login" method = "post">
						<label for="username">Username</label>
    					<input type="text" id="username" placeholder="Enter your username" name="username" required>

 					<!-- Password -->
						<label for="password">Password</label>
						<input type="password" id="password" placeholder="Enter your password" name="password" required>
	 					
	 					<button type="submit" class="login-btn">LOG IN</button>	

						 <!-- Sign up Link -->
                        <p class="link">Create a new account <a href="/onlineTour/signup.jsp">Sign up</a></p>
                        <p class="link">Forgot password ?<a href="/onlineTour/forgotPassword.jsp">click here</a></p>
                        <p class="link">Delete Your Account <a href="/onlineTour/deleteAccount.jsp">click here</a></p>
                        <p class="link">Log in as Admin <a href="${pageContext.request.contextPath}/admin/login">click here</a></p>
					
					
					
					</div>
					
					</form>
				</div>
			</div>
		</div>
</div>
	<!-- Footer -->
  <footer class="footer">
    <p>&copy; 2025 TripVista Tour & Travel | All Rights Reserved</p>
    <div class="footer-links">
      <a href="privacy-policy.html">Privacy Policy</a> |
      <a href="terms.html">Terms of Service</a>
    </div>
  </footer>	
</body>
</div>
</html>