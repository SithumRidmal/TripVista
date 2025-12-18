<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tour Package Details</title>
   <link rel="stylesheet" type="text/css" href="css/tourDetails.css">
</head>
<body>
  <div class="container">
        <h2>Tour Package Details</h2>

        <div class="info">
            <p><strong>Destination:</strong> ${tourPackage.destination}</p>
            <p><strong>Price:</strong> $${tourPackage.price}</p>
            <p><strong>Description:</strong></p>
            <p>${tourPackage.description}</p>
        </div>

    <form action="AddToFavouritesServlet" method="post">
        <input type="hidden" name="packageId" value="${tourPackage.id}">
        <button type="submit">Add to Favourites</button>
    </form>
    
    <div class="back-btn">
            <a href="HomeServlet">Back to Home</a>
        </div>
    </div>

</body>
</html>