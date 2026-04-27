package com.hospital.controller;

import com.hospital.bean.Appointment;
import com.hospital.dao.AppointmentDAO;
import java.io.IOException;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/book-appointment")
public class BookAppointmentServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private AppointmentDAO appointmentDAO = new AppointmentDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer patientId = (Integer) session.getAttribute("userId");
        String userRole = (String) session.getAttribute("userRole");
        
        if (patientId == null || !"patient".equals(userRole)) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        LocalDate appointmentDate = LocalDate.parse(request.getParameter("appointmentDate"));
        String timeSlot = request.getParameter("timeSlot");
        
        // Check if time slot is available
        if (!appointmentDAO.isTimeSlotAvailable(doctorId, appointmentDate, timeSlot)) {
            request.setAttribute("errorMessage", "Selected time slot is not available. Please choose another time.");
            request.setAttribute("doctorId", doctorId);
            request.getRequestDispatcher("book-appointment.jsp").forward(request, response);
            return;
        }
        
        Appointment appointment = new Appointment();
        appointment.setPatientId(patientId);
        appointment.setDoctorId(doctorId);
        appointment.setAppointmentDate(appointmentDate);
        appointment.setTimeSlot(timeSlot);
        appointment.setStatus("Scheduled");
        
        boolean success = appointmentDAO.bookAppointment(appointment);
        
        if (success) {
            response.sendRedirect("my-appointments.jsp?success=Appointment booked successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to book appointment. Please try again.");
            request.setAttribute("doctorId", doctorId);
            request.getRequestDispatcher("book-appointment.jsp").forward(request, response);
        }
    }
}