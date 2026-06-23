<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%@ page import="model.User" %>
<%@ page import="model.Vehicle" %>
<%@ page import="model.Booking" %>
<%@ page import="java.util.List" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"admin".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("login.jsp?error=Admin access required.");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel - Vehicle Service Center</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container mt-4">
    <h2>Admin Dashboard</h2>
    <div class="card p-4 mb-4">
        <h5>Users</h5>
        <table class="table table-bordered mt-3">
            <thead>
            <tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Role</th></tr>
            </thead>
            <tbody>
            <%
                List<User> users = (List<User>) request.getAttribute("users");
                if (users == null || users.isEmpty()) {
            %>
            <tr><td colspan="5" class="text-center">No users found.</td></tr>
            <%
                } else {
                    for (User user : users) {
            %>
            <tr>
                <td><%= user.getUserId() %></td>
                <td><%= user.getName() %></td>
                <td><%= user.getEmail() %></td>
                <td><%= user.getPhone() %></td>
                <td><%= user.getRole() %></td>
            </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
    <div class="card p-4 mb-4">
        <h5>Vehicles</h5>
        <table class="table table-bordered mt-3">
            <thead>
            <tr><th>ID</th><th>User ID</th><th>Name</th><th>Number</th><th>Model</th><th>Type</th></tr>
            </thead>
            <tbody>
            <%
                List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
                if (vehicles == null || vehicles.isEmpty()) {
            %>
            <tr><td colspan="6" class="text-center">No vehicles found.</td></tr>
            <%
                } else {
                    for (Vehicle vehicle : vehicles) {
            %>
            <tr>
                <td><%= vehicle.getVehicleId() %></td>
                <td><%= vehicle.getUserId() %></td>
                <td><%= vehicle.getVehicleName() %></td>
                <td><%= vehicle.getVehicleNumber() %></td>
                <td><%= vehicle.getVehicleModel() %></td>
                <td><%= vehicle.getVehicleType() %></td>
            </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
    <div class="card p-4 mb-4">
        <h5>Bookings</h5>
        <table class="table table-bordered mt-3">
            <thead>
            <tr><th>ID</th><th>User ID</th><th>Vehicle ID</th><th>Service</th><th>Date</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
            <%
                List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
                if (bookings == null || bookings.isEmpty()) {
            %>
            <tr><td colspan="7" class="text-center">No bookings found.</td></tr>
            <%
                } else {
                    for (Booking booking : bookings) {
            %>
            <tr>
                <td><%= booking.getBookingId() %></td>
                <td><%= booking.getUserId() %></td>
                <td><%= booking.getVehicleId() %></td>
                <td><%= booking.getServiceType() %></td>
                <td><%= booking.getBookingDate() %></td>
                <td><%= booking.getStatus() %></td>
                <td>
                    <form action="admin" method="post" class="form-inline">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">
                        <select class="form-control mr-2" name="status">
                            <option value="Pending" <%= "Pending".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Pending</option>
                            <option value="Approved" <%= "Approved".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Approved</option>
                            <option value="Completed" <%= "Completed".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Completed</option>
                            <option value="Cancelled" <%= "Cancelled".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Cancelled</option>
                        </select>
                        <button type="submit" class="btn btn-sm btn-primary">Update</button>
                    </form>
                </td>
            </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
    <a href="dashboard" class="btn btn-secondary">Back to Dashboard</a>
</div>
</body>
</html>
