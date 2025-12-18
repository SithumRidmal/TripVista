<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page session="true" %>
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
    <meta charset="UTF-8">
    <title>Update Your Account Details</title>
    <link rel="stylesheet" href="css/updateuserform.css">
    <%
    String error = request.getParameter("error");
    if ("updateFailed".equals(error)) {
%>
<script>
    alert("Update failed. Please try again.");
</script>
<%
    }
%>
<script>
    function validateForm() {
        const firstName = document.getElementById("firstName").value.trim();
        const lastName = document.getElementById("lastName").value.trim();
        const mobile = document.getElementById("mobileNumber").value.trim();
        const country = document.getElementById("country").value.trim();

        if (!firstName && !lastName && !mobile && !country) {
            alert("Please fill in at least one field to update.");
            return false; // Prevent form submission
        }
        return true; // Allow submission
    }
</script>
</head>
<body>
<!-- Navigation Bar -->
        <header class="header">
        	<div class="logo">
    			<img src="/onlineTour/images/logo3.png" alt="TripVista Logo" class="logo-img" />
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
<div class="container">
    <h2>Update Account Details</h2>
    <div class="info">Logged in as: <strong><%= user.getUsername() %></strong></div>
    <div class="note">You can update <u>any one or more</u> of the fields below. Leave others blank to keep them unchanged.</div>

    <form action="UpdateUser" method="post" onsubmit="return validateForm();">
        <div class="form-group">
            <label for="firstName">New First Name</label>
            <input type="text" id="firstName" name="firstName" placeholder="Enter new first name">
        </div>

        <div class="form-group">
            <label for="lastName">New Last Name</label>
            <input type="text" id="lastName" name="lastName" placeholder="Enter new last name">
        </div>

        <div class="form-group">
            <label for="mobileNumber">New Mobile Number</label>
            <input type="text" id="mobileNumber" name="mobileNumber" placeholder="Enter new mobile number">
        </div>

        <div class="form-group">
            <label for="country">New Country</label>
            <input type="text" id="country" name="country" placeholder="Enter new country">
        </div>

        <input type="submit" value="Update My Info">
    </form>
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