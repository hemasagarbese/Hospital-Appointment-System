<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null || !userRole.equals("patient")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h2>Patient Dashboard</h2>
                <p>Welcome to your dashboard. Manage your appointments and view doctors.</p>
                
                <div class="row mt-4">
                    <div class="col-md-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <h5 class="card-title">View Doctors</h5>
                                <p class="card-text">Browse available doctors and book appointments</p>
                                <a href="view-doctors.jsp" class="btn btn-primary">View Doctors</a>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <h5 class="card-title">My Appointments</h5>
                                <p class="card-text">View your upcoming and past appointments</p>
                                <a href="appointments" class="btn btn-primary">View Appointments</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>