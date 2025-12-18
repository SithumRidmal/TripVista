<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file = "./partials/top.jsp" %>

    <title>Admin-Tour-Guides</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/tour-guides.css">
    
    <%
	    request.setAttribute("activePage", "guides");
	%>
    
    <%@ include file = "./partials/middle.jsp" %>

    <!-- Main Content Area -->
    <main class="table">
        <section class="table-header">
            <h1>Manage Tour Guides</h1>
            <button onclick="openGuideModal(this)" class="updateBtn"><i class="fas fa-plus"></i> Add</button>
        </section>

        <section class="table-body">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Image</th>
                        <th>Email</th>
                        <th>Phone Number</th>
                        <th>Experience (Years)</th>
                        <th>Bio</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td>John Doe</td>
                        <td><img src="../images/user.jpg" alt=""></td>
                        <td>you@example.com</td>
                        <td>0719125323</td>
                        <td>4</td>
                        <td>Hii</td>
                        <td class="text-center">
                            <button onclick="openEditModal(this)" class="updateBtn"><i class="fas fa-edit"></i></button>
                            <button class="removeBtn"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>John Doe</td>
                        <td><img src="../images/user.jpg" alt=""></td>
                        <td>nuwa@gmail.com</td>
                        <td>0719125323</td>
                        <td>4</td>
                        <td>Hiiiii</td>
                        <td class="text-center">
                            <button onclick="openEditModal(this)" class="updateBtn"><i class="fas fa-edit"></i></button>
                            <button class="removeBtn"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </section>

        <div class="input-box">
            <div class="input-field">
                <input type="text" id="searchId2" placeholder="Enter Guide ID">
                <button class="updateBtn" onclick="searchItemsById()">Search</button>
                <button class="reloadBtn" onclick="resetTable()">Reset</button>
            </div>
        </div>
    </main>

<!-- Modal Overlay -->
<div id="guideModalOverlay" class="modal-overlay hidden">
    <div class="modal-content tour-card">
      <span onclick="closeGuideModal()" class="close-btn">&times;</span>
      <h2 id="guide-form-title" class="form-title">Add Tour Guide</h2>
  
      <form action="submit_guide.php" method="POST" enctype="multipart/form-data" class="tour-form">
        <div>
          <label for="guideName" class="label">Full Name</label>
          <input type="text" id="guideName" name="guideName" class="input" required />
        </div>

        <div>
            <label for="guideImage" class="label">Profile Image</label>
            <input type="file" id="guideImage" name="guideImage" class="input" accept="image/*" required />
            <div id="preview-container" class="preview-container"></div>
        </div>

        <div>
          <label for="guideEmail" class="label">Email</label>
          <input type="email" id="guideEmail" name="guideEmail" class="input" required />
        </div>
  
        <div>
          <label for="guidePhone" class="label">Phone Number</label>
          <input type="tel" id="guidePhone" name="guidePhone" class="input" required />
        </div>
  
        <div>
          <label for="experience" class="label">Years of Experience</label>
          <input type="number" id="experience" name="experience" class="input" min="0" required />
        </div>
  
        <div>
          <label for="bio" class="label">Short Bio</label>
          <textarea id="bio" name="bio" class="input" rows="4" required></textarea>
        </div>
  

        <div class="btn-group">
          <button id="guide-btn" type="submit" class="submit-btn">Add Guide</button>
          <a href="#" onclick="closeGuideModal()" class="cancel-btn">Cancel</a>
        </div>
      </form>
    </div>
  </div>
      
      <script src="tour-guides.js"></script>
</body>
</html>
