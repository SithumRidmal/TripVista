<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tripvista.modal.Tourist" %>
<%
    Tourist user = (Tourist) session.getAttribute("userDetails");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
 <div class="page-container">
<head>
    <title>User Profile</title>
    <link rel="stylesheet" href="css/dashboard.css">
    
    <%
    String msg = request.getParameter("msg");
    if ("updated".equals(msg)) {
%>
<script>
    alert("Your details have been successfully updated.");
</script>
<%
    }
%>
</head>
<body>

 <div class="profile-page">
 <!-- Navigation Bar -->
        <header class="header">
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
  	<div class="profile-section">
  		<div class="profile-container">
        	<h2>Welcome, <%= user.getFirstName() %> <%= user.getLastName() %>!</h2>
        	<p>Username: <span><%= user.getUsername() %></span></p>
        	<p>Email: <span><%= user.getEmail() %></span></p>
        	<p>Mobile Number: <span><%= user.getMobileNumber() %></span></p>
        	<p>Country: <span><%= user.getCountry() %></span></p>
        
        	 <!-- Logout Button -->
        	<form action="Logout" method="post">
            	<button type="submit" class="logout-btn">Logout</button>
        	</form>
        	
        	<form action="Favourites" method="get">
    			<button type="submit" class = "viewfav-btn">View Favourites</button>
			</form>
			
			<button class = "dltAcnt-btn" onclick = "location.href = 'deleteAccount.jsp'">Delete Your Account</button>
			<button class = "dltAcnt-btn" onclick = "location.href = 'updateUserForm.jsp'">Update Your Account Details</button>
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
