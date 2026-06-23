package dao;

import db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Booking;

public class BookingDAO {
    public boolean bookService(Booking booking) {
        String sql = "INSERT INTO bookings (user_id, vehicle_id, service_type, booking_date, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, booking.getUserId());
            ps.setInt(2, booking.getVehicleId());
            ps.setString(3, booking.getServiceType());
            ps.setDate(4, booking.getBookingDate());
            ps.setString(5, booking.getStatus() == null ? "Pending" : booking.getStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("BookingDAO.bookService error: " + e.getMessage());
            return false;
        }
    }

    public List<Booking> getBookingsByUserId(int userId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM bookings WHERE user_id = ?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Booking booking = mapRow(rs);
                bookings.add(booking);
            }
        } catch (Exception e) {
            System.err.println("BookingDAO.getBookingsByUserId error: " + e.getMessage());
        }
        return bookings;
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM bookings";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                bookings.add(mapRow(rs));
            }
        } catch (Exception e) {
            System.err.println("BookingDAO.getAllBookings error: " + e.getMessage());
        }
        return bookings;
    }

    public boolean updateStatus(int bookingId, String status) {
        String sql = "UPDATE bookings SET status = ? WHERE booking_id = ?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("BookingDAO.updateStatus error: " + e.getMessage());
            return false;
        }
    }

    private Booking mapRow(ResultSet rs) throws Exception {
        Booking booking = new Booking();
        booking.setBookingId(rs.getInt("booking_id"));
        booking.setUserId(rs.getInt("user_id"));
        booking.setVehicleId(rs.getInt("vehicle_id"));
        booking.setServiceType(rs.getString("service_type"));
        booking.setBookingDate(rs.getDate("booking_date"));
        booking.setStatus(rs.getString("status"));
        return booking;
    }
}
