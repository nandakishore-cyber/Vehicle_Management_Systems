package controller;

import dao.VehicleDAO;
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

@WebServlet("/vehicle")
public class VehicleServlet extends HttpServlet {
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
        request.getRequestDispatcher("vehicles.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        String action = request.getParameter("action");
        VehicleDAO dao = new VehicleDAO();

        if ("add".equals(action)) {
            Vehicle vehicle = new Vehicle();
            vehicle.setUserId(currentUser.getUserId());
            vehicle.setVehicleName(request.getParameter("vehicleName"));
            vehicle.setVehicleNumber(request.getParameter("vehicleNumber"));
            vehicle.setVehicleModel(request.getParameter("vehicleModel"));
            vehicle.setVehicleType(request.getParameter("vehicleType"));
            dao.addVehicle(vehicle);
        }

        response.sendRedirect("vehicle?action=list");
    }
}
