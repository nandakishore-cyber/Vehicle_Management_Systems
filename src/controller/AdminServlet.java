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

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        if (!"admin".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("dashboard");
            return;
        }

        List<User> users = new UserDAO().getAllUsers();
        List<Vehicle> vehicles = new VehicleDAO().getAllVehicles();
        List<Booking> bookings = new BookingDAO().getAllBookings();

        request.setAttribute("users", users);
        request.setAttribute("vehicles", vehicles);
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            String status = request.getParameter("status");
            new BookingDAO().updateStatus(bookingId, status);
        }
        response.sendRedirect("admin");
    }
}
