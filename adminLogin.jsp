<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login | LA BARBERIA</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet" href="css/adminLogin.css">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">

</head>

<body>

<div class="overlay"></div>

<div class="login-box">

    <h1>LA BARBERIA</h1>

    <h3>Admin Login</h3>

    <% if("unauthorized".equals(request.getParameter("error"))){ %>
        <div class="alert alert-warning text-center">
            Please log in to access the Admin Panel.
        </div>
    <% } else if(request.getParameter("error") != null){ %>
        <div class="alert alert-danger text-center">
            Invalid Username or Password
        </div>
    <% } else if("logged_out".equals(request.getParameter("msg"))){ %>
        <div class="alert alert-success text-center">
            You have logged out successfully.
        </div>
    <% } %>


    <form action="AdminLoginServlet" method="post">

        <div class="mb-3">

            <label class="form-label">Username</label>

            <input type="text"
                   name="username"
                   class="form-control"
                   placeholder="Enter Username"
                   required>

        </div>

        <div class="mb-4">

            <label class="form-label">Password</label>

            <input type="password"
                   name="password"
                   class="form-control"
                   placeholder="Enter Password"
                   required>

        </div>

        <button type="submit" class="login-btn">
            Login
        </button>

    </form>

    <a href="index.jsp" class="back-home">
        ← Back to Home
    </a>

</div>

</body>
</html>