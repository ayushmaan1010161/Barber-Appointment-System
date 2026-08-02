<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>LA BARBERIA</title>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark fixed-top custom-navbar">

<div class="container-fluid px-5">

<a class="navbar-brand logo" href="#">
LA BARBERIA
</a>

<button class="navbar-toggler"
data-bs-toggle="collapse"
data-bs-target="#navbarMenu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse"
id="navbarMenu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="#home">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#about">About</a>
</li>

<li class="nav-item">
<a class="nav-link" href="bookAppointment.jsp">
Book Appointment
</a>
</li>

<li class="nav-item">
<a class="nav-link" href="adminLogin.jsp">
Admin Login
</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- ================= HERO ================= -->

<section class="hero"
id="home">

<div class="overlay"></div>

<div class="container ">

<div class="hero-content">

<h1>LA BARBERIA</h1>

<h4>Premium Grooming Since 2001</h4>

<p>

Experience premium haircuts, beard styling, and
professional grooming services delivered by skilled
barbers in a clean and hygienic environment.

</p>

<a href="bookAppointment.jsp" class="btn btn-warning mt-3 px-4 py-2 fw-semibold">Book Appointment Now</a>

</div>

</div>

</section>

<!-- ================= WHY CHOOSE US ================= -->

<section class="why-choose">

<div class="container-fuid px-5">

<h2>Why Choose Us</h2>

<p class="section-subtitle">
Experience exceptional grooming with skilled barbers,
a hygienic environment, and premium service trusted
by customers since 2001.
</p>

<div class="row g-4">

<!-- Card 1 -->

<div class="col-lg-3 col-md-6">

<div class="feature-card">

<i class="bi bi-award-fill"></i>

<h5>Since 2001</h5>

<p>

Serving customers with trusted grooming services
for more than two decades.

</p>

</div>

</div>

<!-- Card 2 -->

<div class="col-lg-3 col-md-6">

<div class="feature-card">

<i class="bi bi-scissors"></i>

<h5>Experienced Barbers</h5>

<p>

Our professional barbers specialize in modern
and classic hairstyles with precision.

</p>

</div>

</div>

<!-- Card 3 -->

<div class="col-lg-3 col-md-6">

<div class="feature-card">

<i class="bi bi-shield-check"></i>

<h5>Hygienic Environment</h5>

<p>

Clean equipment, sanitized tools and a safe
grooming experience for every customer.

</p>

</div>

</div>

<!-- Card 4 -->

<div class="col-lg-3 col-md-6">

<div class="feature-card">

<i class="bi bi-stars"></i>

<h5>Premium Service</h5>

<p>

Every haircut is delivered with attention,
quality and complete customer satisfaction.

</p>

</div>

</div>

</div>

</div>

</section>
<!-- ================= ABOUT SECTION ================= -->

<section class="about-section" id="about">

    <div class="container">

        <div class="section-title">

            <h2>Meet Our Expert Barbers</h2>

            <div class="gold-line"></div>

            <p class="section-subtitle">
                Our experienced barbers deliver premium grooming services with
                precision, professionalism and attention to every detail.
            </p>

        </div>

        <div class="row g-4">

            <!-- Barber 1 -->

            <div class="col-lg-3 col-md-6">

                <div class="barber-card">

                    <img src="images/barber1.jpg" class="img-fluid" alt="Leyon">

                    <div class="barber-content">

                        <h4>Leyon</h4>

                        <span class="designation">Master Barber</span>

                        <hr>

                        <p><i class="bi bi-award-fill"></i>12+ Years Experience</p>

                        <p><i class="bi bi-scissors"></i>Hair Cut & Beard Styling</p>

                        <p><i class="bi bi-calendar-check-fill"></i>Monday - Saturday</p>

                        <a href="bookAppointment.jsp?barber=Leyon" class="btn btn-outline-warning btn-sm w-100 mt-2 fw-semibold">
                            <i class="bi bi-calendar-plus me-1"></i> Book Appointment
                        </a>

                    </div>

                </div>

            </div>

            <!-- Barber 2 -->

            <div class="col-lg-3 col-md-6">

                <div class="barber-card">

                    <img src="images/barber2.jpg" class="img-fluid" alt="Denim">

                    <div class="barber-content">

                        <h4>Denim</h4>

                        <span class="designation">Hair Stylist</span>

                        <hr>

                        <p><i class="bi bi-award-fill"></i>9+ Years Experience</p>

                        <p><i class="bi bi-scissors"></i>Modern Hair Styling</p>

                        <p><i class="bi bi-calendar-check-fill"></i>Tuesday - Sunday</p>

                        <a href="bookAppointment.jsp?barber=Denim" class="btn btn-outline-warning btn-sm w-100 mt-2 fw-semibold">
                            <i class="bi bi-calendar-plus me-1"></i> Book Appointment
                        </a>

                    </div>

                </div>

            </div>

            <!-- Barber 3 -->

            <div class="col-lg-3 col-md-6">

                <div class="barber-card">

                    <img src="images/barber3.jpg" class="img-fluid" alt="David">

                    <div class="barber-content">

                        <h4>David</h4>

                        <span class="designation">Fade Expert</span>

                        <hr>

                        <p><i class="bi bi-award-fill"></i>10+ Years Experience</p>

                        <p><i class="bi bi-scissors"></i>Fade & Beard Sculpting</p>

                        <p><i class="bi bi-calendar-check-fill"></i>Monday - Friday</p>

                        <a href="bookAppointment.jsp?barber=David" class="btn btn-outline-warning btn-sm w-100 mt-2 fw-semibold">
                            <i class="bi bi-calendar-plus me-1"></i> Book Appointment
                        </a>

                    </div>

                </div>

            </div>

            <!-- Barber 4 -->

            <div class="col-lg-3 col-md-6">

                <div class="barber-card">

                    <img src="images/barber4.jpg" class="img-fluid" alt="Sam">

                    <div class="barber-content">

                        <h4>Sam</h4>

                        <span class="designation">Senior Grooming Specialist</span>

                        <hr>

                        <p><i class="bi bi-award-fill"></i>11+ Years Experience</p>

                        <p><i class="bi bi-scissors"></i>Premium Grooming</p>

                        <p><i class="bi bi-calendar-check-fill"></i>Wednesday - Sunday</p>

                        <a href="bookAppointment.jsp?barber=Sam" class="btn btn-outline-warning btn-sm w-100 mt-2 fw-semibold">
                            <i class="bi bi-calendar-plus me-1"></i> Book Appointment
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>
<!-- ================= FOOTER ================= -->

<footer class="footer">

    <div class="container">

        <div class="row">

            <!-- Shop -->

            <div class="col-lg-4 col-md-6 mb-4">

                <h3>LA BARBERIA</h3>

                <p>
                    Premium grooming destination providing world-class haircuts,
                    beard styling and luxury barber services since 2001.
                </p>

            </div>

            <!-- Services -->

            <div class="col-lg-4 col-md-6 mb-4">

                <h4>Our Services</h4>

                <ul class="footer-links">

                    <li><i class="bi bi-scissors"></i> Hair Cut</li>

                    <li><i class="bi bi-scissors"></i> Beard Styling</li>

                    <li><i class="bi bi-scissors"></i> Hair Wash</li>

                    <li><i class="bi bi-scissors"></i> Hair Spa</li>

                    <li><i class="bi bi-scissors"></i> Hair Coloring</li>

                    <li><i class="bi bi-scissors"></i> Hot Towel Shave</li>

                </ul>

            </div>

            <!-- Contact -->

            <div class="col-lg-4 col-md-12">

                <h4>Visit Us</h4>

                <p><i class="bi bi-geo-alt-fill"></i> Greater Noida, Uttar Pradesh</p>

                <p><i class="bi bi-telephone-fill"></i> +91 98765 43210</p>

                <p><i class="bi bi-envelope-fill"></i> info@labarberia.com</p>

                <p><i class="bi bi-clock-fill"></i> Mon - Sun : 9:00 AM - 9:00 PM</p>

            </div>

        </div>

        <hr>

        <div class="copyright">

            © 2026 LA BARBERIA | All Rights Reserved

        </div>

    </div>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>