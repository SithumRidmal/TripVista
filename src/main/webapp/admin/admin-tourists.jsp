<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file = "./partials/top.jsp" %>

<title>Admin-Tourists</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin-tourists.css">

<%
    request.setAttribute("activePage", "tourists");
%>

<%@ include file = "./partials/middle.jsp" %>

<!-- Main Content Area -->
<main class="table">
    <section class="table-header">
        <h1>Manage Tourists</h1>
        
    </section>

    <section class="table-body">
        <table id="touristTable">
            <thead id="touristTableHeader">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Mobile Number</th>
                    <th>Country</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody id="touristTableBody">
                <c:if test="${empty tourists}">
                    <tr>
                        <td colspan="6">No tourist records found.</td>
                    </tr>
                </c:if>
                <c:forEach var="tourist" items="${tourists}">
                    <tr data-username="${tourist.username}" data-password="${tourist.password}">
                        <td>${tourist.tid}</td>
                        <td>${tourist.firstName} ${tourist.lastName}</td>
                        <td>${tourist.email}</td>
                        <td>${tourist.mobileNumber}</td>
                        <td>${tourist.country}</td>
                        <td class="text-center">
                            <button onclick="openEditModal(this)" class="updateBtn"><i class="fas fa-edit"></i></button>
                            <button class="removeBtn" onclick="confirmAction('tourist?action=delete&id=${tourist.tid}')"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </section>

    <div class="input-box">
        <div class="input-field">
            <input type="text" id="searchId2" placeholder="Enter Tourist ID">
            <button class="updateBtn" onclick="searchById()">Search</button>
            <button class="reloadBtn" onclick="resetTable()">Reset</button>
        </div>
    </div>
</main>

<div id="touristModal" class="modal hidden">
    <div class="modal-content tourist-card">
        <span class="close-btn" onclick="closeModal()">&times;</span>
        <h2 id="form-title" class="form-title">Add New Tourist</h2>
        <form action="tourist" method="POST" class="tourist-form" enctype="multipart/form-data">
        
            <input type="hidden" id="action" name="action" value="create">
            
            <!-- Tourist ID (hidden for editing) -->
            <input type="hidden" id="touristId" name="id">
    
            <!-- Form Inputs -->
            <div>
                <label for="firstName" class="label">First Name</label>
                <input type="text" id="firstName" name="firstName" placeholder="John" class="input" required>
            </div>
            <div>
                <label for="lastName" class="label">Last Name</label>
                <input type="text" id="lastName" name="lastName" placeholder="Doe" class="input" required>
            </div>
            <div>
                <label for="email" class="label">Email Address</label>
                <input type="email" id="email" name="email" placeholder="john.doe@example.com" class="input" required>
            </div>
            <div>
                <label for="mobile" class="label">Mobile Number</label>
                <input type="text" id="mobile" name="mobile" placeholder="1234567890" class="input" required>
            </div>
            <div>
                <label for="country" class="label">Country</label>
                <input type="text" id="country" name="country" placeholder="Country" class="input" required>
            </div>
            <div>
                <label for="username" class="label">Username</label>
                <input type="text" id="username" name="username" placeholder="john_doe" class="input" required>
            </div>
            <div class="btn-group">
                <button id="tourist-btn" type="submit" class="submit-btn">Add Tourist</button>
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

<script src="${pageContext.request.contextPath}/admin/scripts/admin-tourists.js"></script>

</body>
</html>
