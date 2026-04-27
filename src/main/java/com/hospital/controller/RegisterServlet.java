package com.hospital.controller;

import com.hospital.bean.Patient;
import com.hospital.bean.Doctor;
import com.hospital.dao.PatientDAO;
import com.hospital.dao.DoctorDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private PatientDAO patientDAO = new PatientDAO();
    private DoctorDAO doctorDAO = new DoctorDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String specialty = request.getParameter("specialty");
        
        boolean success = false;
        
        if ("patient".equals(role)) {
            Patient patient = new Patient();
            patient.setName(name);
            patient.setEmail(email);
            success = patientDAO.registerPatient(patient, password);
        } else if ("doctor".equals(role)) {
            Doctor doctor = new Doctor();
            doctor.setName(name);
            doctor.setEmail(email);
            doctor.setSpecialty(specialty);
            success = doctorDAO.registerDoctor(doctor, password);
        }
        
        if (success) {
            response.sendRedirect("login.jsp?success=Registration successful. Please login.");
        } else {
            request.setAttribute("errorMessage", "Registration failed. Email might already exist.");
            if ("patient".equals(role)) {
                request.getRequestDispatcher("register-patient.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("register-doctor.jsp").forward(request, response);
            }
        }
    }
}