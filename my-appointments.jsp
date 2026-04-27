<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.bean.Appointment" %>
<%@ page import="java.util.List" %>
<%
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null || !userRole.equals("patient")) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    if (appointments == null) {
        response.sendRedirect("appointments");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Appointments</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container mt-5">
        <h2>My Appointments</h2>
        
        <% String success = request.getParameter("success");
           if (success != null) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% if (appointments.isEmpty()) { %>
            <div class="alert alert-info">You have no appointments scheduled.</div>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>Doctor</th>
                            <th>Date</th>
                            <th>Time Slot</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Appointment appointment : appointments) { %>
                            <tr>
                                <td><%= appointment.getDoctorName() %></td>
                                <td><%= appointment.getAppointmentDate() %></td>
                                <td><%= appointment.getTimeSlot() %></td>
                                <td>
                                    <span class="badge bg-<%= 
                                        "Scheduled".equals(appointment.getStatus()) ? "primary" : 
                                        "Completed".equals(appointment.getStatus()) ? "success" : "secondary" %>">
                                        <%= appointment.getStatus() %>
                                    </span>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
        
        <a href="patient-dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
    </div>
</body>
</html>