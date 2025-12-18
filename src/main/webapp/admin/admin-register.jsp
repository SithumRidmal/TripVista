<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Registration</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/admin/images/logo3.png">
    <link rel="stylesheet" href="css/admin-register.css">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
</head>
<body>

	<style>
	@charset "UTF-8";
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background: linear-gradient(to bottom right, #ffffff, #e0f7fa, #f3e5f5);
}

.form-container {
    background: #fff;
    padding: 40px 30px;
    width: 400px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

.back-link {
    display: flex;
    align-items: center;
    font-size: 14px;
    color: #2b6cb0;
    text-decoration: none;
    margin-bottom: 10px;
}

.back-link i {
    font-size: 18px;
    margin-right: 5px;
}

.back-link:hover {
    text-decoration: underline;
}


.admin-form h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #1e3a8a;
    font-weight: 600;
}

.input-group {
    position: relative;
    margin-bottom: 20px;
}

.icon-left {
    position: absolute;
    top: 50%;
    left: 15px;
    transform: translateY(-50%);
    color: #2b6cb0;
    font-size: 20px;
}

.input-group input {
    width: 100%;
    padding: 12px 15px 12px 45px;
    border: 1px solid #ccc;
    border-radius: 8px;
    outline: none;
    font-size: 16px;
    color: #555;
    transition: border-color 0.3s ease;
}

.input-group input:focus {
    border-color: #3b82f6;
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
}

.password-toggle {
    position: absolute;
    top: 50%;
    right: 15px;
    transform: translateY(-50%);
    font-size: 20px;
    color: #2b6cb0;
    cursor: pointer;
}

.forgot-link {
    text-align: right;
    margin-bottom: 15px;
}

.forgot-link a {
    font-size: 14px;
    color: #2b6cb0;
    text-decoration: none;
}

.forgot-link a:hover {
    text-decoration: underline;
}

.btn-submit {
    width: 100%;
    padding: 12px;
    background: linear-gradient(to right, #3b82f6, #6366f1);
    color: #fff;
    font-size: 16px;
    font-weight: 600;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.btn-submit:hover {
    background: linear-gradient(to right, #6366f1, #3b82f6);
}

.create-account-link {
    text-align: center;
    margin-top: 15px;
    font-size: 14px;
    color: #2b6cb0;
    font-family: 'Poppins', sans-serif;
}

.create-account-link span {
	color: black;
}

.create-account-link a {
    color: #2b6cb0;
    text-decoration: none;
}

.create-account-link a:hover {
    text-decoration: underline;
}

.input-group input[type="file"],
.input-group select {
    width: 100%;
    padding: 12px 15px 12px 45px;
    border: 1px solid #ccc;
    border-radius: 8px;
    outline: none;
    font-size: 16px;
    color: #555;
    background-color: #fff;
    appearance: none;
    transition: border-color 0.3s ease;
}

.input-group input[type="file"]:focus,
.input-group select:focus {
    border-color: #3b82f6;
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
}

.preview-container {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 0.5rem;
            margin-bottom: 1rem;
        }

        .preview-box {
            position: relative;
            width: 80px;
            height: 80px;
        }

        .preview-box img {
            width: 100%;
            height: 100%;
            border-radius: 0.5rem;
            object-fit: cover;
            border: 1px solid #ccc;
        }

        .remove-btn {
            position: absolute;
            top: -6px;
            right: -6px;
            background-color: #ef4444;
            color: white;
            border: none;
            border-radius: 9999px;
            width: 22px;
            height: 22px;
            font-size: 16px;
            font-weight: bold;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.3);
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        .remove-btn:hover {
            background-color: #dc2626;


	
</style>

	<div class="form-container">
    <a href="${pageContext.request.contextPath}/admin/login" class="back-link"><i class='bx bx-arrow-back'></i> Back</a>
    
    <form action="${pageContext.request.contextPath}/admin" method="POST" class="admin-form" enctype="multipart/form-data">
      <h2>Admin Register</h2>
      
      <input type="hidden" id="action" name="action" value="create">
	  <input type="hidden" id="adminId" name="id">

	  <div class="input-group">
      	<i class='bx bxs-user icon-left'></i>
      	<input type="text" id="name" name="name" placeholder="Full Name" required>
      </div>
      
      <div class="input-group">
      	<i class='bx bxs-contact icon-left'></i>
      	<input type="text" id="username" name="username" placeholder="Username" required>
      </div>
      
      <div class="input-group">
	     <i class='bx bxs-cloud-upload icon-left'></i>
	     <input type="file" id="fileName" name="fileName" class="input" accept="image/*">
	 </div>
	 <div id="preview-container" class="preview-container"></div>
      
      <div class="input-group">
      	<i class='bx bxs-envelope icon-left'></i>
      	<input type="email" id="email" name="email" placeholder="Email" required>
      </div>

      <div class="input-group">
        <i class='bx bxs-lock-alt icon-left'></i>
        <input type="password" id="password" name="password" placeholder="Password" required>
        <i class='bx bx-show password-toggle' onclick="togglePassword()"></i>
      </div>
      


      <button type="submit" class="btn-submit">Register</button>

      <div class="create-account-link">
        <span>Already have an Account? </span>
        <a href="${pageContext.request.contextPath}/admin/login">Login</a>
      </div>

    </form>
  </div>

	<script>
	    function togglePassword() {
	      const passwordInput = document.getElementById('password');
	      const icon = document.querySelector('.password-toggle');
	      if (passwordInput.type === 'password') {
	        passwordInput.type = 'text';
	        icon.classList.remove('bx-show');
	        icon.classList.add('bx-hide');
	      } else {
	        passwordInput.type = 'password';
	        icon.classList.remove('bx-hide');
	        icon.classList.add('bx-show');
	      }
	    }
	</script>


    
    <script src="${pageContext.request.contextPath}/admin/scripts/admin-register.js"></script>
    
    
</body>
</html>
