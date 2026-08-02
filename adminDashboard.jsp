<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.text.SimpleDateFormat" %>
<%@ page import="com.barber.Appointment, com.barber.AppointmentDAO" %>

<%
    if (session == null || session.getAttribute("adminUser") == null) {
        response.sendRedirect("adminLogin.jsp?error=unauthorized");
        return;
    }
    int totalAppointments = AppointmentDAO.getTotalAppointmentsCount();
    int todayBookings = AppointmentDAO.getTodayBookingsCount();
    int pendingAppointments = AppointmentDAO.getPendingAppointmentsCount();
    List<Appointment> recentList = AppointmentDAO.getRecentAppointments(5);
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | LA BARBERIA</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/adminDashboard.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>

<body>

<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="index.jsp">LA BARBERIA</a>
    <div>
      <a href="LogoutServlet" class="logout-btn">
        <i class="fa-solid fa-right-from-bracket"></i> Logout
      </a>
    </div>
  </div>
</nav>

<!-- ================= HERO ================= -->
<section class="hero">
  <div class="container">
    <h1>Welcome Back, Admin 👋</h1>
    <p>Manage appointments quickly and efficiently.</p>
  </div>
</section>

<!-- ================= CARDS ================= -->
<section class="container">
  <div class="row g-4">
    <!-- Total -->
    <div class="col-lg-4">
      <div class="dashboard-card">
        <i class="fa-regular fa-calendar-check"></i>
        <h2><%= totalAppointments %></h2>
        <h4>Total Appointments</h4>
        <p>View every appointment booked.</p>
        <a href="allAppointments.jsp" class="dashboard-btn">View Details</a>
      </div>
    </div>

    <!-- Today -->
    <div class="col-lg-4">
      <div class="dashboard-card">
        <i class="fa-solid fa-calendar-day"></i>
        <h2><%= todayBookings %></h2>
        <h4>Today's Bookings</h4>
        <p>Appointments scheduled today.</p>
        <a href="todayAppointments.jsp" class="dashboard-btn">View Details</a>
      </div>
    </div>

    <!-- Pending -->
    <div class="col-lg-4">
      <div class="dashboard-card">
        <i class="fa-solid fa-clock"></i>
        <h2><%= pendingAppointments %></h2>
        <h4>Pending</h4>
        <p>Appointments waiting for confirmation.</p>
        <a href="pendingAppointments.jsp" class="dashboard-btn">View Details</a>
      </div>
    </div>
  </div>

  <!-- ================= RECENT APPOINTMENTS ================= -->
  <div class="recent-card mt-5">
    <h2>
      <i class="fa-regular fa-clock"></i> Recent Appointments
    </h2>
    <div class="table-responsive">
      <table class="table align-middle">
        <thead>
          <tr>
            <th>Customer</th>
            <th>Phone</th>
            <th>Barber</th>
            <th>Service</th>
            <th>Date</th>
            <th>Time</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <% if (recentList != null && !recentList.isEmpty()) { 
               for (Appointment app : recentList) { 
                   String formattedDate = app.getAppointmentDate() != null ? dateFormat.format(app.getAppointmentDate()) : "-";
                   String status = app.getStatus() != null ? app.getStatus() : "Pending";
          %>
            <tr>
              <td><%= app.getCustomerName() %></td>
              <td><%= app.getCustomerPhone() != null ? app.getCustomerPhone() : "-" %></td>
              <td><%= app.getBarberName() %></td>
              <td><%= app.getService() %></td>
              <td><%= formattedDate %></td>
              <td><%= app.getAppointmentTime() %></td>
              <td>
                <% if ("Completed".equalsIgnoreCase(status)) { %>
                  <span class="badge bg-success">Completed</span>
                <% } else if ("Booked".equalsIgnoreCase(status) || "Confirmed".equalsIgnoreCase(status)) { %>
                  <span class="badge bg-primary">Booked</span>
                <% } else { %>
                  <span class="badge bg-warning text-dark">Pending</span>
                <% } %>
              </td>
              <td>
                <% if ("Pending".equalsIgnoreCase(status)) { %>
                  <a href="UpdateAppointmentStatusServlet?id=<%= app.getId() %>&status=Booked&redirect=adminDashboard.jsp" class="btn btn-primary btn-sm me-1">Confirm</a>
                <% } %>
                <% if (!"Completed".equalsIgnoreCase(status)) { %>
                  <a href="UpdateAppointmentStatusServlet?id=<%= app.getId() %>&status=Completed&redirect=adminDashboard.jsp" class="btn btn-success btn-sm me-1">Complete</a>
                <% } %>
                <a href="DeleteAppointmentServlet?id=<%= app.getId() %>&redirect=adminDashboard.jsp" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this appointment?');">Delete</a>
              </td>
            </tr>

          <%   } 
             } else { %>
            <tr>
              <td colspan="8" class="text-center text-muted py-4">No recent appointments found.</td>
            </tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>
</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>