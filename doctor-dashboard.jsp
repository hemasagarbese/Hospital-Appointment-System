<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.bean.Appointment" %>
<%@ page import="java.util.List" %>
<%
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null || !userRole.equals("doctor")) {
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
    <title>Doctor Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container mt-5">
        <h2>My Schedule</h2>
        <p>View your upcoming appointments.</p>
        
        <% if (appointments.isEmpty()) { %>
            <div class="alert alert-info">You have no upcoming appointments.</div>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>Patient</th>
                            <th>Date</th>
                            <th>Time Slot</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Appointment appointment : appointments) { %>
                            <tr>
                                <td><%= appointment.getPatientName() %></td>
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
    </div>
</body>
</html>