<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
 <div class="page-container">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>forgot password Page</title>
    <link rel="stylesheet" href="css/forgotpsw.css">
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
%>
    </script>
   	

</head>
<body>

<div class="forgotpsw-page">
 <!-- Navigation Bar -->
        <header class="header">
        	<div class="logo">
    			<img src="/onlineTour/images/logo3.png" alt="TripVista Logo" class="logo-img" />
    				TripVista
 			</div>
            <nav class="navbar">
                <div class="nav-links">
                    <button class="nav-btn">Home</button>
                    <span class="separator">/</span>
                    <button class="nav-btn">Browse Tours</button>
                    <span class="separator">/</span>
                    <button class="nav-btn">Account</button>
                </div>
            </nav>
        </header>

 <!-- Content Section -->
        <div class="content">
            <!-- login Form Section -->
            <div class="forgotpsw-section">
                <div class="forgotpsw-card">
                    <h2>FORGOT PASSWORD</h2>
					<form action = "forgotPsw" method = "post">
	
						<!-- Username -->
                        <label for="username">Username</label>
                        <input type="text" id="username" placeholder="Enter your username" name="userName" required>

                        <!-- Email -->
                        <label for="email">Email</label>
                        <input type="email" id="email" placeholder="Enter your email" name="email" required>
	
						<!--New Password -->
						<label for="password">Enter New Password</label>
						<input type="password" id="password" placeholder="Enter your password" name="newPassword" required>
	 					
	 					<!--Re-enter New Password -->
						<label for="password">Re-Enter New Password</label>
						<input type="password" id="re-enterpassword" placeholder="Re-Enter your password" name="re-enter-newPassword" required>
	 					
	 					
	 					<button type="submit" class="update-btn">Update Password</button>
	 					
	 					<p class="link">Back to Login <a href="/onlineTour/login.jsp">click here</a></p>
	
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
</body>
</div>
</html>