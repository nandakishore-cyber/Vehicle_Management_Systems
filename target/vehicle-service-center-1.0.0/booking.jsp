<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%@ page import="model.Vehicle" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("currentUser") == null) {
        response.sendRedirect("login.jsp?error=Please login to continue.");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Service - Vehicle Service Center</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container mt-4">
    <h2>Book Service</h2>
    <div class="card p-4 mb-4">
        <form action="booking" method="post">
            <div class="form-group">
                <label>Select Vehicle</label>
                <select class="form-control" name="vehicleId" required>
                    <%
                        List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
                        if (vehicles != null && !vehicles.isEmpty()) {
                            for (Vehicle vehicle : vehicles) {
                    %>
                    <option value="<%= vehicle.getVehicleId() %>"><%= vehicle.getVehicleName() %> - <%= vehicle.getVehicleNumber() %></option>
                    <%
                            }
                        } else {
                    %>
                    <option disabled>No vehicles available</option>
                    <%
                        }
                    %>
                </select>
            </div>
            <div class="form-group">
                <label>Service Type</label>
                <select class="form-control" name="serviceType" required>
                    <option>Oil Change</option>
                    <option>General Service</option>
                    <option>Engine Repair</option>
                    <option>Tyre Replacement</option>
                </select>
            </div>
            <div class="form-group">
                <label>Booking Date</label>
                <input type="date" class="form-control" name="bookingDate" required>
            </div>
            <button type="submit" class="btn btn-primary">Book Service</button>
        </form>
    </div>
    <a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
</div>
</body>
</html>
