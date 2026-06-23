<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%@ page import="model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp?error=Please login to continue.");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Vehicle Service Center</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <div class="row mt-4 mb-3">
        <div class="col-md-12">
            <h2>Dashboard</h2>
            <p>Welcome, <%= currentUser.getName() %></p>
            <a class="btn btn-secondary" href="vehicle">Manage Vehicles</a>
            <a class="btn btn-primary" href="booking">Book Service</a>
            <a class="btn btn-danger" href="logout">Logout</a>
        </div>
    </div>

    <div class="row">
        <div class="col-md-3">
            <div class="card p-3 mb-3">
                <h5>Total Users</h5>
                <p><strong><%= request.getAttribute("totalUsers") %></strong></p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3 mb-3">
                <h5>Your Vehicles</h5>
                <p><strong><%= request.getAttribute("totalVehicles") %></strong></p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3 mb-3">
                <h5>Your Bookings</h5>
                <p><strong><%= request.getAttribute("totalBookings") %></strong></p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card p-3 mb-3">
                <h5>Completed Services</h5>
                <p><strong><%= request.getAttribute("completedServices") %></strong></p>
            </div>
        </div>
    </div>

    <div class="card mt-4 p-4">
        <h5>Recent Bookings</h5>
        <table class="table table-bordered mt-3">
            <thead>
            <tr>
                <th>Booking ID</th>
                <th>Vehicle ID</th>
                <th>Service</th>
                <th>Date</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <%
                List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
                if (bookings == null || bookings.isEmpty()) {
            %>
            <tr><td colspan="5" class="text-center">No bookings yet.</td></tr>
            <%
                } else {
                    for (Booking booking : bookings) {
            %>
            <tr>
                <td><%= booking.getBookingId() %></td>
                <td><%= booking.getVehicleId() %></td>
                <td><%= booking.getServiceType() %></td>
                <td><%= booking.getBookingDate() %></td>
                <td><%= booking.getStatus() %></td>
            </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
