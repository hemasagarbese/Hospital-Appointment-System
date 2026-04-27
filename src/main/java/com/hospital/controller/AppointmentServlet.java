package com.hospital.controller;

import com.hospital.bean.Appointment;
import com.hospital.dao.AppointmentDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/appointments")
public class AppointmentServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private AppointmentDAO appointmentDAO = new AppointmentDAO();
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        String userRole = (String) session.getAttribute("userRole");
        
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        List<Appointment> appointments;
        
        if ("patient".equals(userRole)) {
            appointments = appointmentDAO.getPatientAppointments(userId);
            request.setAttribute("appointments", appointments);
            request.getRequestDispatcher("my-appointments.jsp").forward(request, response);
        } else if ("doctor".equals(userRole)) {
            appointments = appointmentDAO.getDoctorAppointments(userId);
            request.setAttribute("appointments", appointments);
            request.getRequestDispatcher("doctor-dashboard.jsp").forward(request, response);
        }
    }
}