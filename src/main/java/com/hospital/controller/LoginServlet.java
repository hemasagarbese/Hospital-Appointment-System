package com.hospital.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.hospital.bean.User;
import com.hospital.dao.DoctorDAO;
import com.hospital.dao.PatientDAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private PatientDAO patientDAO = new PatientDAO();
    private DoctorDAO doctorDAO = new DoctorDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        
        User user = null;
        
        if ("patient".equals(role)) {
            user = patientDAO.login(email, password);
        } else if ("doctor".equals(role)) {
            user = doctorDAO.login(email, password);
        }
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("userRole", user.getRole());
            session.setAttribute("userName", user.getName());
            
            // Set cookies
            Cookie userCookie = new Cookie("userName", user.getName());
            userCookie.setMaxAge(60 * 60 * 24); // 24 hours
            response.addCookie(userCookie);
            
            if ("patient".equals(role)) {
                response.sendRedirect("patient-dashboard.jsp");
            } else {
                response.sendRedirect("doctor-dashboard.jsp");
            }
        } else {
            request.setAttribute("errorMessage", "Invalid email, password, or role");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}