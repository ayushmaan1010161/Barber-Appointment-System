<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.text.SimpleDateFormat, java.util.Date" %>
<%@ page import="com.barber.Appointment, com.barber.AppointmentDAO" %>

<%
    if (session == null || session.getAttribute("adminUser") == null) {
        response.sendRedirect("adminLogin.jsp?error=unauthorized");
        return;
    }
    List<Appointment> allList = AppointmentDAO.getAllAppointments();
    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    String todayStr = dateFormat.format(new Date());
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Today's Bookings | LA BARBERIA</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/adminDashboard.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>

<body>

<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="adminDashboard.jsp">LA BARBERIA</a>
    <div>
      <a href="adminDashboard.jsp" class="btn btn-outline-light btn-sm me-2"><i class="fa-solid fa-arrow-left"></i> Dashboard</a>
      <a href="LogoutServlet" class="logout-btn"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </div>
  </div>
</nav>

<section class="hero">
  <div class="container">
    <h1>Today's Bookings ☀️</h1>
    <p>Appointments scheduled for today.</p>
  </div>
</section>

<section class="container mb-5">
  <div class="recent-card">
    <div class="table-responsive">
      <table class="table align-middle">
        <thead>
          <tr>
            <th>ID</th>
            <th>Customer</th>
            <th>Phone</th>
            <th>Barber</th>
            <th>Service</th>
            <th>Time</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <% 
             boolean found = false;
             if (allList != null) { 
               for (Appointment app : allList) { 
                   String appDateStr = app.getAppointmentDate() != null ? app.getAppointmentDate().toString() : "";
                   if (todayStr.equals(appDateStr)) {
                       found = true;
                       String status = app.getStatus() != null ? app.getStatus() : "Pending";
          %>
            <tr>
              <td>#<%= app.getId() %></td>
              <td><%= app.getCustomerName() %></td>
              <td><%= app.getCustomerPhone() != null ? app.getCustomerPhone() : "-" %></td>
              <td><%= app.getBarberName() %></td>
              <td><%= app.getService() %></td>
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
                  <a href="UpdateAppointmentStatusServlet?id=<%= app.getId() %>&status=Booked&redirect=todayAppointments.jsp" class="btn btn-primary btn-sm me-1">Confirm</a>
                <% } %>
                <% if (!"Completed".equalsIgnoreCase(status)) { %>
                  <a href="UpdateAppointmentStatusServlet?id=<%= app.getId() %>&status=Completed&redirect=todayAppointments.jsp" class="btn btn-success btn-sm me-1">Complete</a>
                <% } %>
                <a href="DeleteAppointmentServlet?id=<%= app.getId() %>&redirect=todayAppointments.jsp" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?');">Delete</a>
              </td>
            </tr>

          <%       }
               }
             }
             if (!found) { %>
            <tr>
              <td colspan="8" class="text-center text-muted py-4">No appointments scheduled for today.</td>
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
