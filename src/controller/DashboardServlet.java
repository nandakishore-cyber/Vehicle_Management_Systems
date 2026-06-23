package controller;

import dao.BookingDAO;
import dao.UserDAO;
import dao.VehicleDAO;
import model.Booking;
import model.User;
import model.Vehicle;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        BookingDAO bookingDAO = new BookingDAO();
        UserDAO userDAO = new UserDAO();
        VehicleDAO vehicleDAO = new VehicleDAO();

        List<Booking> bookings = bookingDAO.getBookingsByUserId(currentUser.getUserId());
        int totalUsers = userDAO.getAllUsers().size();
        int totalVehicles = vehicleDAO.getVehiclesByUserId(currentUser.getUserId()).size();
        int totalBookings = bookings.size();
        long completedServices = bookings.stream().filter(b -> "Completed".equalsIgnoreCase(b.getStatus())).count();

        request.setAttribute("user", currentUser);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalVehicles", totalVehicles);
        request.setAttribute("totalBookings", totalBookings);
        request.setAttribute("completedServices", completedServices);
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}
