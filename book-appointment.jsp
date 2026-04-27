<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.bean.Doctor" %>
<%
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null || !userRole.equals("patient")) {
        response.sendRedirect("login.jsp");
        return;
    }

    String doctorIdParam = request.getParameter("doctorId");
    if (doctorIdParam == null) {
        response.sendRedirect("view-doctors.jsp");
        return;
    }
    
    int doctorId = Integer.parseInt(doctorIdParam);
    DoctorDAO doctorDAO = new DoctorDAO();
    Doctor doctor = doctorDAO.getDoctorById(doctorId);
    
    if (doctor == null) {
        response.sendRedirect("view-doctors.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h4 class="text-center">Book Appointment with <%= doctor.getName() %></h4>
                    </div>
                    <div class="card-body">
                        <% String errorMessage = (String) request.getAttribute("errorMessage");
                           if (errorMessage != null) { %>
                            <div class="alert alert-danger"><%= errorMessage %></div>
                        <% } %>
                        
                        <form action="book-appointment" method="post">
                            <input type="hidden" name="doctorId" value="<%= doctorId %>">
                            
                            <div class="mb-3">
                                <label for="appointmentDate" class="form-label">Appointment Date</label>
                                <input type="date" class="form-control" id="appointmentDate" name="appointmentDate" 
                                       min="<%= java.time.LocalDate.now() %>" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="timeSlot" class="form-label">Time Slot</label>
                                <select class="form-select" id="timeSlot" name="timeSlot" required>
                                    <option value="">Select Time Slot</option>
                                    <option value="9:00 AM">9:00 AM</option>
                                    <option value="10:00 AM">10:00 AM</option>
                                    <option value="11:00 AM">11:00 AM</option>
                                    <option value="2:00 PM">2:00 PM</option>
                                    <option value="3:00 PM">3:00 PM</option>
                                    <option value="4:00 PM">4:00 PM</option>
                                </select>
                            </div>
                            
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-primary">Book Appointment</button>
                                <a href="view-doctors.jsp" class="btn btn-secondary">Cancel</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>