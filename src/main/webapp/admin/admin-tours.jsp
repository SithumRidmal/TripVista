<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.List" %>
<%
    if (request.getAttribute("tours") == null) {
        response.sendRedirect("tour?action=view");
        return;
    }
%>

<%@ include file="./partials/top.jsp" %>

<title>Admin-Tours</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin-tours.css">

<%
    request.setAttribute("activePage", "tours");
%>

<%@ include file="./partials/middle.jsp" %>

<main class="table">
    <section class="table-header">
        <h1>Manage Tours</h1>
        <button id="openModalBtn" class="updateBtn"><i class="fas fa-plus"></i> Add</button>
    </section>

    <section class="table-body">
        <table id="tourTable">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Destination</th>
                    <th>Guide</th>
                    <th>Price (USD)</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:if test="${empty tours}">
                    <tr><td colspan="7">No tour records found.</td></tr>
                </c:if>
                <c:forEach var="tour" items="${tours}">
                    <tr>
                        <td>${tour.id}</td>
                        <td>${tour.title}</td>
                        <td>${tour.destination}</td>
                        <td>${tour.guide}</td>
                        <td>${tour.price}</td>
                        <td>${tour.description}</td>
                        <td class="text-center">
                            <button id="editBtn" class="updateBtn"><i class="fas fa-edit"></i></button>
                            <button class="removeBtn" onclick="confirmAction('tour?action=delete&id=${tour.id}')"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </section>

    <div class="input-box">
        <div class="input-field">
            <input type="text" id="searchId2" placeholder="Enter Tour ID">
            <button class="updateBtn" onclick="searchItemsById()">Search</button>
            <button class="reloadBtn" onclick="resetTable()">Reset</button>
        </div>
    </div>
</main>

<!-- Modal Overlay for Add/Edit -->
<div id="modalOverlay" class="modal-overlay hidden">
    <div class="modal-content tour-card">
        <span id="closeModalBtn" class="close-btn">&times;</span>
        <h2 id="form-title" class="form-title">Add Tour Package</h2>
        <form action="${pageContext.request.contextPath}/tour" method="POST" enctype="multipart/form-data" class="tour-form">
            <input type="hidden" id="action" name="action" value="create">
            <input type="hidden" id="tourId" name="id">

            <div>
                <label for="title" class="label">Package Title</label>
                <input type="text" id="title" name="title" class="input" required />
            </div>

            <div>
                <label for="destination" class="label">Destination</label>
                <input type="text" id="destination" name="destination" class="input" required />
            </div>

            <div>
                <label for="mapEmbedUrl" class="label">Google Maps Embed URL</label>
                <input type="url" id="mapEmbedUrl" name="mapEmbedUrl" class="input" placeholder="Paste Google Maps embed URL" required />
            </div>

            <div>
                <label for="guide" class="label">Tour Guide</label>
                <select id="guide" name="guide" class="input" required>
                    <option value="" disabled selected>Select Tour Guide</option>
                    <option value="John Smith">John Smith</option>
                    <option value="Ayesha Perera">Ayesha Perera</option>
                    <option value="Liam Fernando">Liam Fernando</option>
                </select>
            </div>

            <div>
                <label for="price" class="label">Price (USD)</label>
                <input type="number" id="price" name="price" class="input" required />
            </div>

            <div>
                <label for="description" class="label">Description</label>
                <textarea id="description" name="description" class="input" rows="4" required></textarea>
            </div>

            <div>
                <label for="fileName" class="label">Thumbnail Image</label>
                <input type="file" id="fileName" name="fileName" class="input" accept="image/*" required />
            </div>

            <div>
                <label for="images" class="label">Upload Additional Images</label>
                <input type="file" id="images" name="images" class="input" accept="image/*" multiple />
                <div id="preview-container" class="preview-container"></div>
            </div>

            <div class="btn-group">
                <button id="tour-btn" type="submit" class="submit-btn">Add Tour</button>
                <a href="#" id="cancelBtn" class="cancel-btn">Cancel</a>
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

<script src="${pageContext.request.contextPath}/admin/scripts/admin-tours.js"></script>
</body>
</html>
