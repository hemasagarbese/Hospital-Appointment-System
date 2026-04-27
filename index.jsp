<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Check if user is already logged in
    String userRole = (String) session.getAttribute("userRole");
    if (userRole != null) {
        if ("patient".equals(userRole)) {
            response.sendRedirect("patient-dashboard.jsp");
        } else if ("doctor".equals(userRole)) {
            response.sendRedirect("doctor-dashboard.jsp");
        }
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Hospital Appointment System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 100px 0;
            text-align: center;
        }
        .feature-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            margin-bottom: 30px;
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-10px);
        }
        .feature-icon {
            font-size: 3rem;
            color: #667eea;
            margin-bottom: 1rem;
        }
        .btn-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            color: white;
        }
        .navbar-brand {
            font-weight: bold;
            font-size: 1.5rem;
        }
        .stats-section {
            background: #f8f9fa;
            padding: 80px 0;
        }
        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            color: #667eea;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="fas fa-hospital-alt me-2"></i>
                MedAppoint
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="login.jsp">Login</a>
                <div class="dropdown">
                    <button class="btn btn-outline-primary dropdown-toggle" type="button" id="registerDropdown" data-bs-toggle="dropdown">
                        Register
                    </button>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="register-patient.jsp">As Patient</a></li>
                        <li><a class="dropdown-item" href="register-doctor.jsp">As Doctor</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <h1 class="display-4 fw-bold mb-4">Welcome to Hospital Appointment System</h1>
                    <p class="lead mb-5">Book your medical appointments easily and manage your healthcare schedule with our modern digital platform</p>
                    <div class="d-flex gap-3 justify-content-center flex-wrap">
                        <a href="login.jsp" class="btn btn-light btn-lg btn-custom">Get Started</a>
                        <a href="#features" class="btn btn-outline-light btn-lg">Learn More</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-5">
        <div class="container">
            <div class="row text-center mb-5">
                <div class="col-lg-8 mx-auto">
                    <h2 class="display-5 fw-bold mb-3">Why Choose Our System?</h2>
                    <p class="lead">Experience the future of healthcare management</p>
                </div>
            </div>
            <div class="row">
                <div class="col-md-4">
                    <div class="card feature-card">
                        <div class="card-body text-center p-4">
                            <div class="feature-icon">
                                <i class="fas fa-user-clock"></i>
                            </div>
                            <h4 class="card-title">Easy Booking</h4>
                            <p class="card-text">Book appointments with your preferred doctors in just a few clicks. No more waiting in long queues.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card">
                        <div class="card-body text-center p-4">
                            <div class="feature-icon">
                                <i class="fas fa-stethoscope"></i>
                            </div>
                            <h4 class="card-title">Expert Doctors</h4>
                            <p class="card-text">Access to qualified medical professionals across various specialties. Find the right doctor for your needs.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card">
                        <div class="card-body text-center p-4">
                            <div class="feature-icon">
                                <i class="fas fa-calendar-check"></i>
                            </div>
                            <h4 class="card-title">Smart Scheduling</h4>
                            <p class="card-text">Manage your appointments efficiently with our intelligent scheduling system that prevents double-booking.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works -->
    <section class="stats-section">
        <div class="container">
            <div class="row text-center mb-5">
                <div class="col-lg-8 mx-auto">
                    <h2 class="display-5 fw-bold mb-3">How It Works</h2>
                </div>
            </div>
            <div class="row">
                <div class="col-md-3 text-center">
                    <div class="stat-number">1</div>
                    <h5>Register</h5>
                    <p>Create your account as a patient or doctor</p>
                </div>
                <div class="col-md-3 text-center">
                    <div class="stat-number">2</div>
                    <h5>Login</h5>
                    <p>Access your personalized dashboard</p>
                </div>
                <div class="col-md-3 text-center">
                    <div class="stat-number">3</div>
                    <h5>Book/Manage</h5>
                    <p>Schedule or view your appointments</p>
                </div>
                <div class="col-md-3 text-center">
                    <div class="stat-number">4</div>
                    <h5>Get Care</h5>
                    <p>Receive the medical attention you need</p>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="py-5">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 text-center">
                    <h3 class="mb-4">Ready to Get Started?</h3>
                    <p class="lead mb-4">Join thousands of patients and doctors who trust our platform for their healthcare needs</p>
                    <div class="d-flex gap-3 justify-content-center flex-wrap">
                        <a href="register-patient.jsp" class="btn btn-primary btn-lg btn-custom">
                            <i class="fas fa-user me-2"></i>Register as Patient
                        </a>
                        <a href="register-doctor.jsp" class="btn btn-outline-primary btn-lg">
                            <i class="fas fa-user-md me-2"></i>Register as Doctor
                        </a>
                    </div>
                    <p class="mt-3">
                        Already have an account? <a href="login.jsp" class="text-decoration-none">Login here</a>
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <h5><i class="fas fa-hospital-alt me-2"></i>MedAppoint</h5>
                    <p>Your trusted partner in healthcare management</p>
                </div>
                <div class="col-md-6 text-end">
                    <p>&copy; 2024 Hospital Appointment System. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>