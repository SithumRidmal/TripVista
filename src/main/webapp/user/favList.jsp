<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tripvista.modal.TourPackage" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<div class="page-container">
<head>
    <meta charset="UTF-8">
    <title>Your Favourite Packages</title>
    <link rel="stylesheet" href="css/favList.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Roboto&display=swap" rel="stylesheet">
    
</head>
<body>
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
<h2>Your Favourite Tour Packages</h2>

<c:forEach var="pkg" items="${favList}">
    <div class="card">
    <div class="card-image">
        <img src="https://via.placeholder.com/150" alt="Tour Image">
    </div>
    <div class="card-content">
        <h3>${pkg.destination}</h3>
        <p>${pkg.description}</p>
        <p><strong>Price:</strong> $${pkg.price}</p>

        <form action="RemoveFavourites" method="post" class="remove-form">
            <input type="hidden" name="packageId" value="${pkg.id}">
            <button type="submit" class="remove-btn">Remove</button>
        </form>
    </div>
</div>

</c:forEach>

<c:if test="${empty favList}">
    <p>You haven't added any favourite packages yet.</p>
</c:if>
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
