<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file = "./partials/top.jsp" %>

    <title>Admin-Bookings</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin-bookings.css">
    
    <%
    	request.setAttribute("activePage", "bookings");
	%>
    
    <%@ include file = "./partials/middle.jsp" %>

    <!-- Main Content Area -->
    <main class="table">
        <section class="table-header">
            <h1>To be Approved</h1>
        </section>

        <section class="table-body">
            <table>
                <thead>
                    <tr>
                        <th>UserID</th>
                        <th>BookingID</th>
                        <th>Package Title</th>
                        <th>Location</th>
                        <th>Guide</th>
                        <th>No of People</th>
                        <th>Date</th>
                        <th>Total Price (USD)</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>101</td>
                        <td>Tropical</td>
                        <td>Sigiriya</td>
                        <td>John Smith</td>
                        <td>120</td>
                        <td>Test 123</td>
                        <td>Test 123</td>
                        <td>Test 123</td>
                        <td class="text-center">
                            <button class="updateBtn"><i class="fa-solid fa-thumbs-up"></i></button>
                            <button class="removeBtn"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                    <tr>
                        <td>102</td>
                        <td>Paradise</td>
                        <td>Ella</td>
                        <td>Liam Fernando</td>
                        <td>120</td>
                        <td>Test 123</td>
                        <td>Test 123</td>
                        <td>Hiiiiiii</td>
                        <td class="text-center">
                            <button class="updateBtn"><i class="fa-solid fa-thumbs-up"></i></button>
                            <button class="removeBtn"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </section>

        <div class="input-box">
            <div class="input-field">
                <input type="text" id="searchId2" placeholder="Enter User ID/Booking ID">
                <button class="updateBtn" onclick="searchItemsById()">Search</button>
                <button class="reloadBtn" onclick="resetTable()">Reset</button>
            </div>
        </div>
    </main>
</body>
</html>
