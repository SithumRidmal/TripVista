<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file = "./partials/top.jsp" %>

    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/css/admin-dashboard.css">
    
    <%
		request.setAttribute("activePage", "dashboard");
	%>
    
    <%@ include file = "./partials/middle.jsp" %>

            <!--main-->
            <div class="main">
                <div class="topbar">
                   
                </div>
    
                <!--Cards-->
                <div class="cardBox">
                    <div class="card">
                        <div>
                            <div class="numbers"></div>
                            <div class="cardName">User Count</div>
                        </div>
                        <div class="iconBx">
                            <ion-icon name="person-outline"></ion-icon>
                        </div>
                    </div>
                    <div class="card">
                        <div>
                            <div class="numbers"></div>
                            <div class="cardName">Auctions Count</div>
                        </div>
                        <div class="iconBx">
                            <ion-icon name="albums-outline"></ion-icon>
                        </div>
                    </div>
                    <div class="card">
                        <div>
                            <div class="numbers"></div>
                            <div class="cardName">Items Count (To Accept)</div>
                        </div>
                        <div class="iconBx">
                            <ion-icon name="cube-outline"></ion-icon>
                        </div>
                    </div>
                </div>
                <div class="bookings">
                    <div class="recentBookings">
                        <div class="cardHeader">
                            <h2>Recent Auctions</h2>
                            <a href="#" class="btn">View All</a>
                        </div>
                        <table>
                            <thead>
                                <tr>
                                    <td>Bid ID</td>
                                    <td>Item ID</td>
                                    <td>Highest Bid</td>
                                    <td>Ending Date</td>
                                </tr>
                            </thead>
                            <tbody> 

                            </tbody>
                        </table>
                    </div>
                </div>
               
            </div>
        </div>
        <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
        <script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>

</body>
</html>