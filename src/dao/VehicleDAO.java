package dao;

import db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Vehicle;

public class VehicleDAO {
    public boolean addVehicle(Vehicle vehicle) {
        String sql = "INSERT INTO vehicles (user_id, vehicle_name, vehicle_number, vehicle_model, vehicle_type) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, vehicle.getUserId());
            ps.setString(2, vehicle.getVehicleName());
            ps.setString(3, vehicle.getVehicleNumber());
            ps.setString(4, vehicle.getVehicleModel());
            ps.setString(5, vehicle.getVehicleType());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("VehicleDAO.addVehicle error: " + e.getMessage());
            return false;
        }
    }

    public List<Vehicle> getVehiclesByUserId(int userId) {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT * FROM vehicles WHERE user_id = ?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setVehicleId(rs.getInt("vehicle_id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleName(rs.getString("vehicle_name"));
                vehicle.setVehicleNumber(rs.getString("vehicle_number"));
                vehicle.setVehicleModel(rs.getString("vehicle_model"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicles.add(vehicle);
            }
        } catch (Exception e) {
            System.err.println("VehicleDAO.getVehiclesByUserId error: " + e.getMessage());
        }
        return vehicles;
    }

    public List<Vehicle> getAllVehicles() {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT * FROM vehicles";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setVehicleId(rs.getInt("vehicle_id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleName(rs.getString("vehicle_name"));
                vehicle.setVehicleNumber(rs.getString("vehicle_number"));
                vehicle.setVehicleModel(rs.getString("vehicle_model"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicles.add(vehicle);
            }
        } catch (Exception e) {
            System.err.println("VehicleDAO.getAllVehicles error: " + e.getMessage());
        }
        return vehicles;
    }
}
