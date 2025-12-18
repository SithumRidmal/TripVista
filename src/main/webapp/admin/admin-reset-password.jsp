<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Reset Password</title>
  <link rel="stylesheet" href="css/admin-reset-password.css" />
  <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
</head>
<body>
  <div class="form-container">
    <form action="reset-password.php" method="POST" class="admin-form">
      <h2>Reset Password</h2>
      <input type="hidden" name="token" value="<?php echo $_GET['token']; ?>">

      <div class="input-group">
        <i class='bx bxs-lock-alt'></i>
        <input type="password" name="new_password" placeholder="New Password" required>
      </div>

      <div class="input-group">
        <i class='bx bxs-lock'></i>
        <input type="password" name="confirm_password" placeholder="Confirm Password" required>
      </div>

      <button type="submit" class="btn-submit">Update Password</button>
    </form>
  </div>
</body>
</html>
