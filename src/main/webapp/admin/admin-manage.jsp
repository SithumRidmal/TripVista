<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file = "./partials/top.jsp" %>

    <title>Admin-Manage</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin-manage.css">
    
    <%
    	request.setAttribute("activePage", "admins");
	%>
    
    <%@ include file = "./partials/middle.jsp" %>


    <!-- Main Content Area -->
    <main class="table">
        <section class="table-header">
            <h1>Manage Admins</h1>
			<button type="submit" class="updateBtn" onclick="openModal()"><i class="fas fa-plus"></i> Add</button>
        </section>

        <section class="table-body">
            <table id="adminTable">
                <thead id="adminTableHeader">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Profile Image</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody id="adminTableBody">
                <c:if test="${empty admins}">
					<tr>
					    <td colspan="6">No admin records found.</td>
					</tr>
				</c:if>
                <c:forEach var="admin" items="${admins}">
                    <tr data-username="${admin.username}" data-password="${admin.password}">
                        <td>${admin.id}</td>
                        <td>${admin.name}</td>
                        <td><img src="${pageContext.request.contextPath}/admin/images/pictures/${admin.fileName}"></td>
                        <td>${admin.email}</td>
                        <td>${admin.role}</td>
                        <td class="text-center">
                            <button onclick="openEditModal(this)" class="updateBtn"><i class="fas fa-edit"></i></button>
                            <button class="removeBtn" onclick="confirmAction('admin?action=delete&id=${admin.id}')"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </section>

        <div class="input-box">
            <div class="input-field">
                <input type="text" id="searchId2" placeholder="Enter Admin ID">
                <button class="updateBtn" onclick="searchById()">Search</button>
                <button class="reloadBtn" onclick="resetTable()">Reset</button>
            </div>
        </div>
    </main>

    <div id="adminModal" class="modal hidden">
    <div class="modal-content admin-card">
        <span class="close-btn" onclick="closeModal()">&times;</span>
        <!-- Your existing form here -->
        <h2 id="form-title" class="form-title">Add New Admin</h2>
        <form action="admin" method="POST" class="admin-form" enctype="multipart/form-data">
        
            <input type="hidden" id="action" name="action" value="create">
            
            <!-- Admin ID (hidden for editing) -->
            <input type="hidden" id="adminId" name="id">
    
            <!-- (Same form inputs as before) -->
            <div>
                <label for="name" class="label">Full Name</label>
                <input type="text" id="name" name="name" placeholder="Peter Griffin" class="input" required>
            </div>
            <div id="username-group">
                <label for="username" class="label">Username</label>
                <input type="text" id="username" name="username" placeholder="peter" class="input" required>
            </div>
            <div>
                <label for="adminImage" class="label">Profile Image</label>
                <input type="file" id="fileName" name="fileName" class="input" accept="image/*">
                <div id="preview-container" class="preview-container"></div>
            </div>
            <div>
                <label for="email" class="label">Email Address</label>
                <input type="email" id="email" name="email" placeholder="petergriffin@gmail.com" class="input" required>
            </div>
            <div id="password-group">
                <label id="password-box" for="password" class="label">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter a new password" class="input">
            </div>
            <div>
                <label for="role" class="label">Role</label>
                <select id="role" name="role" class="input" required>
                    <option value="" disabled selected>Select Role</option>
                    <option value="Admin">Admin</option>
                    <option value="Editor">Editor</option>
                    <option value="Manager">Manager</option>
                </select>
            </div>
            <div class="btn-group">
                <button id="admin-btn" type="submit" class="submit-btn">Add Admin</button>
                <a class="cancel-btn" onclick="closeModal()">Cancel</a>
            </div>
        </form>
   	 </div>
	</div>
      
      <script>
		      function confirmAction(url) {
		    		if (confirm("Are you sure you want to proceed?")) {
		    			window.location.href = url;
		    		}
		    	}
      </script>
      <script src="${pageContext.request.contextPath}/admin//scripts/admin-manage.js"></script>
</body>
</html>
