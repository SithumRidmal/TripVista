<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup Unsuccessful</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8f9fa;
        text-align: center;
        padding-top: 100px;
    }

    .container {
        background-color: #fff;
        border: 1px solid #ddd;
        padding: 40px;
        margin: auto;
        width: 400px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        border-radius: 10px;
    }

    h1 {
        color: #dc3545;
    }

    p {
        font-size: 16px;
        margin-top: 20px;
    }

    a {
        display: inline-block;
        margin-top: 25px;
        padding: 10px 20px;
        text-decoration: none;
        background-color: #007bff;
        color: white;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    a:hover {
        background-color: #0056b3;
    }
</style>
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
    <div class="container">
        <h1>❌ Signup Failed</h1>
        <p>There was an error while inserting your data into the database.</p>
        <p>Please try again.</p>
        <a href="signup.jsp">Go Back to Signup</a>
    </div>
</body>
</html>
