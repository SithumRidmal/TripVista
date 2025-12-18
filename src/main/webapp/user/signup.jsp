<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<div class="page-container">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Signup Page</title>
    <link rel="stylesheet" href="css/signup.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    
    <script src="scripts/signup_validations.js"></script>
    
        <script>
    <% 
       String successMessage = (String) session.getAttribute("successMessage");
       if (successMessage != null) { 
    %>
       alert("<%= successMessage %>");
    <% 
       session.removeAttribute("successMessage"); // clear it so it doesn't show again
       } 
    %>
    </script>
</head>
<body>
    <div class="signup-page">
        <!-- Navigation Bar -->
        <header class="header">
        	<div class="logo">
    			<img src="${pageContext.request.contextPath}/user/images/logo3.png" alt="TripVista Logo" class="logo-img" />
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
            <!-- Signup Form Section -->
            <div class="register-section">
                <div class="register-card">
                    <h2>Sign Up</h2>
                    <form action = "signup" method = "post">
                        <!-- First Name -->
                        <label for="firstName">First Name</label>
                        <input type="text" id="firstName" placeholder="Enter your first name" name="firstName" required>

                        <!-- Last Name -->
                        <label for="lastName">Last Name</label>
                        <input type="text" id="lastName" placeholder="Enter your last name" name="lastName" required>

                        <!-- Username -->
                        <label for="username">Username</label>
                        <input type="text" id="username" placeholder="Enter your username" name="username" required>

                        <!-- Email -->
                        <label for="email">Email</label>
                        <input type="email" id="email" placeholder="Enter your email" name="email" required>

                        <!-- Mobile Number -->
                        <label for="mobile">Mobile Number</label>
                        <input type="tel" id="mobile" placeholder="Enter your mobile number" name="mobile" required>

                        <!-- Country -->
                        <label for="country">Country</label>
                        <input type="text" id="country" placeholder="Enter your country" name="country" required>

                        <!-- Password -->
                        <label for="password">Password</label>
                        <input type="password" id="password" placeholder="Enter your password" name="password" required>

                        <!-- Confirm Password -->
                        <label for="confirmPassword">Confirm Password</label>
                        <input type="password" id="confirmPassword" placeholder="Confirm your password" required>

                        <!-- Submit Button -->
                        <button type="submit" class="register-btn">Register</button>

                        <!-- Sign in Link -->
                        <p class="signup-link">Already have an account? <a href="/onlineTour/login.jsp">Sign in</a></p>
                        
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