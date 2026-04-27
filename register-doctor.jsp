<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="java.util.List" %>
<%
    DoctorDAO doctorDAO = new DoctorDAO();
    List<String> specialties = doctorDAO.getAllSpecialties();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Register as Doctor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h4 class="text-center">Register as Doctor</h4>
                    </div>
                    <div class="card-body">
                        <% String errorMessage = (String) request.getAttribute("errorMessage");
                           if (errorMessage != null) { %>
                            <div class="alert alert-danger"><%= errorMessage %></div>
                        <% } %>
                        
                        <form action="register" method="post">
                            <input type="hidden" name="role" value="doctor">
                            
                            <div class="mb-3">
                                <label for="name" class="form-label">Full Name</label>
                                <input type="text" class="form-control" id="name" name="name" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="email" class="form-label">Email</label>
                                <input type="email" class="form-control" id="email" name="email" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="specialty" class="form-label">Specialty</label>
                                <select class="form-select" id="specialty" name="specialty" required>
                                    <option value="">Select Specialty</option>
                                    <% for (String specialty : specialties) { %>
                                        <option value="<%= specialty %>"><%= specialty %></option>
                                    <% } %>
                                </select>
                            </div>
                            
                            <div class="mb-3">
                                <label for="password" class="form-label">Password</label>
                                <input type="password" class="form-control" id="password" name="password" required>
                            </div>
                            
                            <button type="submit" class="btn btn-primary w-100">Register</button>
                        </form>
                        
                        <div class="mt-3 text-center">
                            <p>Already have an account? <a href="login.jsp">Login here</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>