<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String selectedBarber = request.getParameter("barber");
    if(selectedBarber == null) selectedBarber = "";

    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Book Appointment | LA BARBERIA</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">

<style>
.booking-section {
    padding: 100px 0 60px 0;
    background: #111;
    min-height: 100vh;
    color: #fff;
}
.booking-card {
    background: #1a1a1a;
    border: 1px solid #333;
    border-radius: 12px;
    padding: 40px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.5);
}
.booking-card h2 {
    font-family: 'Playfair Display', serif;
    color: #d4af37;
    margin-bottom: 25px;
    text-align: center;
}
.form-label {
    color: #ccc;
    font-weight: 500;
}
.form-control, .form-select {
    background-color: #262626;
    border: 1px solid #444;
    color: #fff;
    padding: 12px;
    border-radius: 8px;
}
.form-control:focus, .form-select:focus {
    background-color: #2d2d2d;
    border-color: #d4af37;
    color: #fff;
    box-shadow: none;
}
.btn-gold {
    background: linear-gradient(135deg, #d4af37, #aa820a);
    color: #000;
    font-weight: 600;
    padding: 14px;
    border-radius: 8px;
    border: none;
    width: 100%;
    margin-top: 15px;
    transition: all 0.3s ease;
}
.btn-gold:hover {
    background: linear-gradient(135deg, #e5bf47, #b88e14);
    color: #000;
    transform: translateY(-2px);
}
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top custom-navbar">
  <div class="container-fluid px-5">
    <a class="navbar-brand logo" href="index.jsp">LA BARBERIA</a>
    <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#navbarMenu">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarMenu">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="index.jsp#home">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="index.jsp#about">Barbers</a></li>
        <li class="nav-item"><a class="nav-link active" href="bookAppointment.jsp">Book Appointment</a></li>
        <li class="nav-item"><a class="nav-link" href="adminLogin.jsp">Admin Login</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- BOOKING FORM SECTION -->
<section class="booking-section">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-lg-6 col-md-8">
        <div class="booking-card">
          <h2>Book Your Appointment</h2>

          <% if ("success".equals(msg)) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
              <i class="bi bi-check-circle-fill me-2"></i> Your appointment has been booked successfully!
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
          <% } else if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
              <i class="bi bi-exclamation-triangle-fill me-2"></i> Failed to book appointment. Please check your input details.
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
          <% } %>

          <form action="BookAppointmentServlet" method="post">
            <div class="mb-3">
              <label for="customerName" class="form-label">Full Name</label>
              <input type="text" class="form-control" id="customerName" name="customerName" placeholder="Enter your full name" required>
            </div>

            <div class="mb-3">
              <label for="customerPhone" class="form-label">Phone Number</label>
              <input type="tel" class="form-control" id="customerPhone" name="customerPhone" placeholder="Enter 10-digit mobile number" required>
            </div>

            <div class="mb-3">
              <label for="barberName" class="form-label">Select Barber</label>
              <select class="form-select" id="barberName" name="barberName" required>
                <option value="" disabled <%= selectedBarber.isEmpty() ? "selected" : "" %>>Choose a Barber</option>
                <option value="Leyon" <%= "Leyon".equalsIgnoreCase(selectedBarber) ? "selected" : "" %>>Leyon - Master Barber</option>
                <option value="Denim" <%= "Denim".equalsIgnoreCase(selectedBarber) ? "selected" : "" %>>Denim - Hair Stylist</option>
                <option value="David" <%= "David".equalsIgnoreCase(selectedBarber) ? "selected" : "" %>>David - Fade Expert</option>
                <option value="Sam" <%= "Sam".equalsIgnoreCase(selectedBarber) ? "selected" : "" %>>Sam - Senior Grooming Specialist</option>
              </select>
            </div>

            <div class="mb-3">
              <label for="service" class="form-label">Select Service</label>
              <select class="form-select" id="service" name="service" required>
                <option value="" disabled selected>Choose a Service</option>
                <option value="Hair Cut">Hair Cut</option>
                <option value="Beard Styling">Beard Styling</option>
                <option value="Hair + Beard">Hair + Beard</option>
                <option value="Hair Spa">Hair Spa</option>
                <option value="Hair Coloring">Hair Coloring</option>
                <option value="Premium Grooming">Premium Grooming</option>
              </select>
            </div>

            <div class="row">
              <div class="col-md-6 mb-3">
                <label for="appointmentDate" class="form-label">Date</label>
                <input type="date" class="form-control" id="appointmentDate" name="appointmentDate" required>
              </div>
              <div class="col-md-6 mb-3">
                <label for="appointmentTime" class="form-label">Time Slot</label>
                <select class="form-select" id="appointmentTime" name="appointmentTime" required>
                  <option value="" disabled selected>Select Time Slot</option>
                  <option value="10:00 AM">10:00 AM</option>
                  <option value="11:30 AM">11:30 AM</option>
                  <option value="01:00 PM">01:00 PM</option>
                  <option value="03:00 PM">03:00 PM</option>
                  <option value="05:30 PM">05:30 PM</option>
                  <option value="07:00 PM">07:00 PM</option>
                </select>
              </div>
            </div>

            <button type="submit" class="btn btn-gold">Confirm Booking</button>
          </form>
        </div>
      </div>
    </div>
  </div>
</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Set minimum date to today
  document.getElementById('appointmentDate').min = new Date().toISOString().split('T')[0];
</script>
</body>
</html>
