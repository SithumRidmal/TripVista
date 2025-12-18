<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%		
		Integer idObj = (Integer) session.getAttribute("id");
		if (idObj == null) {
		    response.sendRedirect("login"); // or wherever appropriate
		    return;
		}
		int id = idObj;
		String name = (String) session.getAttribute("name");
		String username = (String) session.getAttribute("username");
		String email = (String) session.getAttribute("email");
		String picture = (String) session.getAttribute("file_name");
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Your Account - TripVista Tour & Travels</title>
  <link rel="icon" type="image/png" href="images/logo3.png">
  <link rel="stylesheet" href="css/admin-account.css" />
  <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
  <link href="https://unpkg.com/lucide-static@latest/icons.css" rel="stylesheet">
</head>
<body>

  <a href="admin-dashboard.jsp"><button class="back-btn">Back To Dashboard</button></a>

  <div class="container">
    <!-- Sidebar -->
    <div class="sidebar">
      <ul class="nav-list">
        <li><a href="#account-details" class="active"><i class="lucide lucide-user"></i> Account Details</a></li>
        <li><a href="#change-password"><i class="lucide lucide-lock"></i> Change Password</a></li>
      </ul>
    </div>

    <!-- Main Content -->
    <div class="main-content">

      <div class="account-container" id="account-details">
      	<div class="profile-pic-container">
            <img src="${pageContext.request.contextPath}/admin/images/pictures/<%= picture %>" alt="Profile Picture" class="profile-pic" id="currentProfilePic">
            <button type="button" class="edit-pic-btn" id="editBtn"><i class='bx bxs-edit'></i></button>
        </div>
        
        <h2>Your Account</h2>
        

        <form class="account-form" action="${pageContext.request.contextPath}/admin?action=updateAccountDetails" method="POST" enctype="multipart/form-data">
        
          <input type="hidden" name="id" value="<%= id %>">
        
          <label for="fullName">Full Name</label>
          <input type="text" id="name" name="name" value="<%= name %>" />
          
          <label for="username">Username</label>
          <input type="text" id="username" name="username" value="<%= username %>" />

          <label for="email">Email</label>
          <input type="email" id="email" name="email" value="<%= email %>" />
			
		  <input type="file" name="fileName" id="profile-image-input" style="display: none;" />
		  
		  
          <div class="action-buttons">
            <button type="submit" class="save-btn">Save Changes</button>
            <button type="button" class="delete-btn">Delete Account</button>
          </div>
        </form>
      </div>

      <div class="change-password-container" id="change-password">
        <h2>Change Password</h2>
        <form class="change-password-form" action="${pageContext.request.contextPath}/admin?action=updatePassword" method="POST">
          <label for="currentPassword">Current Password</label>
          <input type="password" id="currentPassword" name="currentPassword" placeholder="Enter current password" required />
      
          <label for="newPassword">New Password</label>
          <input type="password" id="newPassword" name="newPassword" placeholder="Enter new password" required />
      
          <label for="confirmPassword">Confirm New Password</label>
          <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm new password" required />
      
          <div class="action-buttons">
            <button type="submit" class="save-btn">Update Password</button>
            <button type="reset" class="delete-btn">Cancel</button>
          </div>
        </form>
      </div>
            
    </div>


<!-- Profile Picture Modal -->
<div class="modal" id="picModal">
    <div class="modal-content">
      <span class="close-btn" id="closeModal">&times;</span>
      <h3 style="color:#2b6cb0; margin-bottom: 1rem;">Change Profile Picture</h3>
  
      <div class="upload-area" id="uploadArea">
        <input type="file" id="newPicInput" accept="image/*" hidden />
        <div class="upload-circle" id="uploadCircle">
          <img id="previewPic" src="${pageContext.request.contextPath}/admin/images/pictures/<%= picture %>" class="preview-pic" alt="Preview" />
          <i class='bx bx-upload upload-icon'></i>
        </div>
      </div>
  
      <button class="save-btn" id="savePicBtn" style="margin-top: 1.2rem;">Save Picture</button>
    </div>
  </div>
 </div>

  <script src="scripts/admin-account.js"></script>
</body>
</html>