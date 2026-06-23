package controller;

import dao.BookingDAO;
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
import java.sql.Date;
import java.util.List;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        List<Vehicle> vehicles = new VehicleDAO().getVehiclesByUserId(currentUser.getUserId());
        request.setAttribute("vehicles", vehicles);
        request.getRequestDispatcher("booking.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        Booking booking = new Booking();
        booking.setUserId(currentUser.getUserId());
        booking.setVehicleId(Integer.parseInt(request.getParameter("vehicleId")));
        booking.setServiceType(request.getParameter("serviceType"));
        booking.setBookingDate(Date.valueOf(request.getParameter("bookingDate")));
        booking.setStatus("Pending");

        new BookingDAO().bookService(booking);
        response.sendRedirect("dashboard");
    }
}
