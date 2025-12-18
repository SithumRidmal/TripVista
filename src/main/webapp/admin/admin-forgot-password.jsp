<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin-Forgot-Password - TripVista Tours & Travels</title>
  <link rel="stylesheet" href="css/admin-forgot-password.css" />
  <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
</head>
<body>
  <div class="form-container">
    <a href="admin-login.html" class="back-link"><i class='bx bx-arrow-back'></i> Back</a>
    <form action="#" method="POST" class="admin-form">
      <h2>Forgot Password</h2>
      <p class="instruction">Enter your email to receive a password reset link.</p>

      <div class="input-group">
        <i class='bx bxs-envelope'></i>
        <input type="email" name="email" placeholder="Email" required>
      </div>

      <button type="submit" class="btn-submit">Send Reset Link</button>
    </form>
  </div>
</body>
</html>
