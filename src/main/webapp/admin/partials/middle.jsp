<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String activePage = (String) request.getAttribute("activePage");
%>
    
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/admin/images/logo3.png">
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://kit.fontawesome.com/46b998f154.js" crossorigin="anonymous"></script>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <div class="logo_content">
            <div class="logo">
                <div class="logo_name">TripVista</div>
            </div>
        </div>
        <ul class="nav_list">
            <li><a href="${pageContext.request.contextPath}/admin/admin-dashboard.jsp" class="<%= "dashboard".equals(activePage) ? "active" : "" %>"><i class='bx bx-grid-alt'></i> <span class="links_name">Dashboard</span></a></li>
            <li><a href="/admin" class="<%= "admins".equals(activePage) ? "active" : "" %>"><i class='bx bx-shield-quarter'></i> <span class="links_name">Admins</span></a></li>
            <li><a href="${pageContext.request.contextPath}/" class="<%= "guides".equals(activePage) ? "active" : "" %>"><i class='bx bxs-group'></i> <span class="links_name">Tour Guides</span></a></li>
            <li><a href="${pageContext.request.contextPath}/admin/admin-tourists.jsp" class="<%= "tourists".equals(activePage) ? "active" : "" %>"><i class='bx bxs-user'></i> <span class="links_name">Tourists</span></a></li>
            <li><a href="${pageContext.request.contextPath}/tour?action=view" class="<%= "tours".equals(activePage) ? "active" : "" %>"><i class='bx bxs-box'></i> <span class="links_name">Tours</span></a></li>
            <li><a href="${pageContext.request.contextPath}/admin/admin-bookings.jsp" class="<%= "bookings".equals(activePage) ? "active" : "" %>"><i class='bx bxs-box'></i> <span class="links_name">Bookings</span></a></li>
            <li><a href="${pageContext.request.contextPath}/admin/admin-reviews.jsp" class="<%= "reviews".equals(activePage) ? "active" : "" %>"><i class='bx bxs-message-dots'></i> <span class="links_name">Reviews</span></a></li>
        </ul>
        <div class="profile_content">
            <div class="profile">
                <div class="profile_details">
                    <a href="${pageContext.request.contextPath}/admin/admin-account.jsp"><img src="${pageContext.request.contextPath}/admin/images/pictures/<%= picture %>" alt="Profile" id="profile_view"></a>
                    <div class="name_job">
                        <div class="name"><%= name %></div>
                        <div class="job"><%= role %></div>
                    </div>
                </div>
                <a onclick="window.location.href='admin?action=logout'"><i class='bx bx-log-out' id="log_out"></i></a>
            </div>
        </div>
    </div>