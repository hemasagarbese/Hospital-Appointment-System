<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="java.util.List" %>
<%
    DoctorDAO doctorDAO = new DoctorDAO();
    List<String> specialties = doctorDAO.getAllSpecialties();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Hospital Appointment System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        .login-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        .login-header i {
            font-size: 3rem;
            margin-bottom: 1rem;
        }
        .login-body {
            padding: 2rem;
        }
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 12px;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            color: white;
        }
        .register-links {
            border-top: 1px solid #eee;
            padding-top: 1.5rem;
            margin-top: 1.5rem;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .feature-highlight {
            background: rgba(102, 126, 234, 0.1);
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
        }
        .feature-highlight i {
            color: #667eea;
            margin-right: 0.5rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-10 col-lg-8">
                <div class="login-container">
                    <!-- Header -->
                    <div class="login-header">
                        <i class="fas fa-hospital-user"></i>
                        <h2 class="mb-0">Welcome Back</h2>
                        <p class="mb-0">Sign in to your account</p>
                    </div>

                    <!-- Body -->
                    <div class="login-body">
                        <div class="row">
                            <!-- Login Form -->
                            <div class="col-md-6">
                                <h4 class="mb-4">Login to Your Account</h4>
                                
                                <% String success = request.getParameter("success");
                                   if (success != null) { %>
                                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                                        <i class="fas fa-check-circle me-2"></i><%= success %>
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                    </div>
                                <% } %>
                                
                                <% String errorMessage = (String) request.getAttribute("errorMessage");
                                   if (errorMessage != null) { %>
                                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                        <i class="fas fa-exclamation-circle me-2"></i><%= errorMessage %>
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                    </div>
                                <% } %>

                                <form action="login" method="post">
                                    <div class="mb-3">
                                        <label for="email" class="form-label">
                                            <i class="fas fa-envelope me-1"></i>Email Address
                                        </label>
                                        <input type="email" class="form-control" id="email" name="email" 
                                               placeholder="Enter your email" required>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="password" class="form-label">
                                            <i class="fas fa-lock me-1"></i>Password
                                        </label>
                                        <input type="password" class="form-control" id="password" name="password" 
                                               placeholder="Enter your password" required>
                                    </div>
                                    
                                    <div class="mb-4">
                                        <label for="role" class="form-label">
                                            <i class="fas fa-user-tag me-1"></i>Select Role
                                        </label>
                                        <select class="form-select" id="role" name="role" required>
                                            <option value="">Choose your role...</option>
                                            <option value="patient">Patient</option>
                                            <option value="doctor">Doctor</option>
                                        </select>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-login w-100 mb-3">
                                        <i class="fas fa-sign-in-alt me-2"></i>Sign In
                                    </button>
                                </form>

                                <!-- Registration Links -->
                                <div class="register-links">
                                    <p class="text-center mb-2">Don't have an account?</p>
                                    <div class="d-grid gap-2">
                                        <a href="register-patient.jsp" class="btn btn-outline-primary">
                                            <i class="fas fa-user me-2"></i>Register as Patient
                                        </a>
                                        <a href="register-doctor.jsp" class="btn btn-outline-primary">
                                            <i class="fas fa-user-md me-2"></i>Register as Doctor
                                        </a>
                                    </div>
                                </div>

                                <!-- Back to Home -->
                                <div class="text-center mt-3">
                                    <a href="index.jsp" class="text-decoration-none">
                                        <i class="fas fa-arrow-left me-1"></i>Back to Home
                                    </a>
                                </div>
                            </div>

                            <!-- Features Sidebar -->
                            <div class="col-md-6 border-start">
                                <h4 class="mb-4">Why Login?</h4>
                                
                                <div class="feature-highlight">
                                    <h6><i class="fas fa-calendar-check"></i>For Patients</h6>
                                    <ul class="list-unstyled small">
                                        <li><i class="fas fa-check text-success me-1"></i>Book appointments easily</li>
                                        <li><i class="fas fa-check text-success me-1"></i>View your appointment history</li>
                                        <li><i class="fas fa-check text-success me-1"></i>Manage your healthcare schedule</li>
                                        <li><i class="fas fa-check text-success me-1"></i>Access qualified doctors</li>
                                    </ul>
                                </div>

                                <div class="feature-highlight">
                                    <h6><i class="fas fa-user-md"></i>For Doctors</h6>
                                    <ul class="list-unstyled small">
                                        <li><i class="fas fa-check text-success me-1"></i>View your appointment schedule</li>
                                        <li><i class="fas fa-check text-success me-1"></i>Manage patient appointments</li>
                                        <li><i class="fas fa-check text-success me-1"></i>Track your availability</li>
                                        <li><i class="fas fa-check text-success me-1"></i>Efficient time management</li>
                                    </ul>
                                </div>

                                <!-- Quick Stats -->
                                <div class="mt-4">
                                    <h6 class="border-bottom pb-2">System Overview</h6>
                                    <div class="row text-center">
                                        <div class="col-6">
                                            <div class="p-2">
                                                <h5 class="text-primary mb-0">50+</h5>
                                                <small class="text-muted">Doctors</small>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="p-2">
                                                <h5 class="text-primary mb-0">1000+</h5>
                                                <small class="text-muted">Patients</small>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="p-2">
                                                <h5 class="text-primary mb-0">10+</h5>
                                                <small class="text-muted">Specialties</small>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="p-2">
                                                <h5 class="text-primary mb-0">5000+</h5>
                                                <small class="text-muted">Appointments</small>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Security Note -->
                                <div class="alert alert-info mt-4 small">
                                    <i class="fas fa-shield-alt me-2"></i>
                                    <strong>Secure Login:</strong> Your information is protected with advanced security measures.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Enhanced form validation
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            const roleSelect = document.getElementById('role');
            
            form.addEventListener('submit', function(e) {
                if (!roleSelect.value) {
                    e.preventDefault();
                    roleSelect.focus();
                    // Add visual feedback
                    roleSelect.classList.add('is-invalid');
                }
            });

            // Remove invalid state when user starts typing/interacting
            roleSelect.addEventListener('change', function() {
                this.classList.remove('is-invalid');
            });

            // Auto-focus on email field
            document.getElementById('email').focus();
        });

        // Simple password visibility toggle (optional enhancement)
        function togglePassword() {
            const passwordField = document.getElementById('password');
            const type = passwordField.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordField.setAttribute('type', type);
        }
    </script>
</body>
</html>