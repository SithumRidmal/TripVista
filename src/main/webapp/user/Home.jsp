<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <title>Tour Guide - Home</title>
    <style>
        .card { border: 1px solid #ccc; padding: 20px; margin: 20px; width: 250px; display: inline-block; vertical-align: top; }
        .card button { margin-top: 10px; }
    </style>
    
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
<%
    String status = request.getParameter("status");
    if ("success".equals(status)) {
%>
    <script>alert("Tour package successfully added to favourites!");</script>
<%
    } else if ("fail".equals(status)) {
%>
    <script>alert("Failed to add tour package to favourites.");</script>
<%
    }
%>



 <h2>Available Tour Packages</h2>
    <c:forEach var="pkg" items="${packages}">
        <div class="card">
            <h3>${pkg.destination}</h3>
            <p>Price: $${pkg.price}</p>
            <form action="TourPkgDetails" method="post">
                <input type="hidden" name="id" value="${pkg.id}">
                <button type="submit">See More</button>
            </form>
        </div>
    </c:forEach>
    <button onclick = 'location.href = "login.jsp"'>login</button>

</body>
</html>