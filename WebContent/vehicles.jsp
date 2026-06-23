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
    <title>Vehicles - Vehicle Service Center</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container mt-4">
    <h2>Vehicles</h2>
    <div class="card p-4 mb-4">
        <h5>Add New Vehicle</h5>
        <form action="vehicle" method="post">
            <input type="hidden" name="action" value="add">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Vehicle Name</label>
                    <input type="text" class="form-control" name="vehicleName" required>
                </div>
                <div class="form-group col-md-6">
                    <label>Vehicle Number</label>
                    <input type="text" class="form-control" name="vehicleNumber" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Vehicle Model</label>
                    <input type="text" class="form-control" name="vehicleModel" required>
                </div>
                <div class="form-group col-md-6">
                    <label>Vehicle Type</label>
                    <select class="form-control" name="vehicleType" required>
                        <option>Car</option>
                        <option>Bike</option>
                        <option>Truck</option>
                        <option>Other</option>
                    </select>
                </div>
            </div>
            <button type="submit" class="btn btn-success">Add Vehicle</button>
        </form>
    </div>

    <div class="card p-4">
        <h5>Your Vehicles</h5>
        <table class="table table-bordered mt-3">
            <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Number</th>
                <th>Model</th>
                <th>Type</th>
            </tr>
            </thead>
            <tbody>
            <%
                List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
                if (vehicles == null || vehicles.isEmpty()) {
            %>
            <tr><td colspan="5" class="text-center">No vehicles found.</td></tr>
            <%
                } else {
                    for (Vehicle vehicle : vehicles) {
            %>
            <tr>
                <td><%= vehicle.getVehicleId() %></td>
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
</div>
</body>
</html>
