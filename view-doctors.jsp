<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.bean.Doctor" %>
<%@ page import="java.util.List" %>
<%
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null || !userRole.equals("patient")) {
        response.sendRedirect("login.jsp");
        return;
    }

    DoctorDAO doctorDAO = new DoctorDAO();
    List<Doctor> doctors;
    String specialtyFilter = request.getParameter("specialty");
    
    if (specialtyFilter != null && !specialtyFilter.isEmpty()) {
        doctors = doctorDAO.getDoctorsBySpecialty(specialtyFilter);
    } else {
        doctors = doctorDAO.getAllDoctors();
    }
    
    List<String> specialties = doctorDAO.getAllSpecialties();
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Doctors</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container mt-5">
        <h2>Available Doctors</h2>
        
        <!-- Filter Form -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" class="row g-3">
                    <div class="col-md-6">
                        <label for="specialty" class="form-label">Filter by Specialty</label>
                        <select class="form-select" id="specialty" name="specialty" onchange="this.form.submit()">
                            <option value="">All Specialties</option>
                            <% for (String specialty : specialties) { %>
                                <option value="<%= specialty %>" <%= specialty.equals(specialtyFilter) ? "selected" : "" %>>
                                    <%= specialty %>
                                </option>
                            <% } %>
                        </select>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Doctors List -->
        <div class="row">
            <% for (Doctor doctor : doctors) { %>
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title"><%= doctor.getName() %></h5>
                            <p class="card-text">
                                <strong>Specialty:</strong> <%= doctor.getSpecialty() %><br>
                                <strong>Email:</strong> <%= doctor.getEmail() %>
                            </p>
                            <a href="book-appointment.jsp?doctorId=<%= doctor.getId() %>" class="btn btn-primary">Book Appointment</a>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>
        
        <% if (doctors.isEmpty()) { %>
            <div class="alert alert-info">No doctors found for the selected specialty.</div>
        <% } %>
    </div>
</body>
</html>