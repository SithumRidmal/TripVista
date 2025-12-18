<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<div class="page-container">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>login Page</title>
    <link rel="stylesheet" href="css/deleteAccount.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
   
   <script>
   <% 
   		String errorMessage = (String) session.getAttribute("errorMessage");
   		if (errorMessage != null) { 
%>
   		alert("❌ <%= errorMessage %>");
<% 
       	session.removeAttribute("errorMessage");
   } 
%>
   </script>
</head>
<body>
<div class="dlt-acnt-page">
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
            <!-- dlt-acnt Form Section -->
            
            <div class="dlt-acnt-section">
                <div class="dlt-acnt-card">
                
    				<h2>Delete Your Account</h2>
    				
   					 <form action="deleteAccount" method="post">
       				 <!-- Username -->
        			<label for="username">Username</label>
    				<input type="text" id="username" placeholder="Enter your username" name="userName" required>

 					<!-- Password -->
					<label for="password">Password</label>
					<input type="password" id="password" placeholder="Enter your password" name="password" required>
	 					
	 					
        			<!-- Confirmation Checkbox -->
        			<label>
            		<input type="checkbox" name="confirmDelete" class = "link" required>
            				Your account will be permanently deleted from the site.
        			</label><br><br>
        			
        			<p class="link">Back to Login  <a href="/onlineTour/login.jsp">click here</a></p>
        			
        			

        			<button type="submit" class="dlt-btn">DELETE ACCOUNT</button>	
        
        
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
