# LA BARBERIA - Barber Appointment System ✂️💈

A modern, full-stack Java EE web application for online barber shop appointment booking and administrative management. Built with Java Servlets, JSP, JDBC, Bootstrap 5, and MySQL.

---

## 🌟 Key Features

### 👤 Customer Experience
- **Interactive Landing Page**: Modern dark-themed UI showcasing salon services, experience history, and master barbers.
- **Appointment Booking**: Book appointments online by choosing a preferred barber (*Leyon, Denim, David, Sam*), service, date, and time slot.
- **Dynamic Input Validation**: Prevents past-date selection and ensures required contact details.

### 🛡️ Admin Dashboard & Management
- **Secure Authentication**: Protected admin login with HTTP session management (`admin` / `12345`).
- **Real-Time Analytics**: Dashboard cards displaying *Total Appointments*, *Today's Bookings*, and *Pending Requests*.
- **Appointment Lifecycle Management**:
  - **Confirm**: Transition status from `Pending` to `Booked`.
  - **Complete**: Mark appointment as `Completed`.
  - **Delete**: Remove cancelled or invalid bookings.
- **Filtered Management Views**:
  - `allAppointments.jsp` — Full view of all historical and current bookings.
  - `pendingAppointments.jsp` — Filtered view focusing on unconfirmed bookings.
  - `todayAppointments.jsp` — Filtered view focusing on today's appointments.
- **Explicit Logout**: Session invalidation via `LogoutServlet`.

---

## 🛠️ Technology Stack

- **Backend**: Java EE (Servlets 4.0), Java Database Connectivity (JDBC), Data Access Object (DAO) Pattern
- **Frontend**: JSP, HTML5, CSS3, JavaScript, Bootstrap 5.3, FontAwesome 6, Bootstrap Icons
- **Database**: MySQL Server 8.0 (`barber_db`)
- **Server**: Apache Tomcat 9.0
- **JDBC Driver**: `mysql-connector-j-8.3.0.jar`

---

## 📁 Project Structure

```
BarberAppointmentSystem/
├── index.jsp                           # Customer home & salon information page
├── bookAppointment.jsp                 # Online appointment booking form
├── adminLogin.jsp                      # Admin login interface
├── adminDashboard.jsp                  # Admin metrics dashboard & recent bookings
├── allAppointments.jsp                 # Full appointment listing & management
├── pendingAppointments.jsp             # Pending appointments filter view
├── todayAppointments.jsp               # Today's appointments filter view
├── schema.sql                          # MySQL database creation & initial seed script
├── README.md                           # Project documentation
├── css/
│   ├── style.css                       # Global & homepage stylesheet
│   ├── adminDashboard.css              # Admin dashboard dark-theme styles
│   └── adminLogin.css                  # Admin login glassmorphism styles
├── js/
│   └── script.js                       # Frontend JavaScript utilities
├── images/                             # Hero background & barber profile images
└── WEB-INF/
    ├── web.xml                         # Deployment descriptor & servlet mappings
    ├── lib/
    │   └── mysql-connector-j-8.3.0.jar # MySQL JDBC driver library
    └── classes/
        └── com/
            └── barber/
                ├── Appointment.java                    # Model POJO
                ├── DBConnection.java                   # JDBC Connection Provider
                ├── AppointmentDAO.java                 # Data Access Object
                ├── AdminLoginServlet.java              # Admin Auth Servlet
                ├── LogoutServlet.java                  # Session Invalidation Servlet
                ├── BookAppointmentServlet.java          # Booking Controller Servlet
                ├── UpdateAppointmentStatusServlet.java # Status Manager Servlet
                └── DeleteAppointmentServlet.java       # Delete Controller Servlet
```

---

## 🚀 Setup & Installation Guide

### Prerequisites
1. **Java Development Kit (JDK)**: Version 11 or higher installed.
2. **Apache Tomcat**: Tomcat 9.0 installed and running.
3. **MySQL Server**: MySQL 8.0 running on `localhost:3306`.

### 1. Database Setup
Create the MySQL database and table by running `schema.sql`:
```bash
mysql -u root -proot < schema.sql
```
*(Or execute `schema.sql` via MySQL Workbench / CLI)*

### 2. Configure Database Connection
Verify or update MySQL credentials in `WEB-INF/classes/com/barber/DBConnection.java`:
```java
private static final String URL = "jdbc:mysql://localhost:3306/barber_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String USER = "root";
private static final String PASSWORD = "root";
```

### 3. Deploy on Tomcat
1. Copy or clone the `BarberAppointmentSystem` directory into Tomcat's `webapps` folder:
   ```
   C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\BarberAppointmentSystem
   ```
2. Recompile Java classes if needed:
   ```bash
   javac -classpath "TOMCAT_LIB/servlet-api.jar;WEB-INF/lib/mysql-connector-j-8.3.0.jar;WEB-INF/classes" -d WEB-INF/classes WEB-INF/classes/com/barber/*.java
   ```
3. Start or reload Tomcat.

### 4. Access the Application
- **Customer Home Page**: `http://localhost:9090/BarberAppointmentSystem/index.jsp`
- **Book Appointment**: `http://localhost:9090/BarberAppointmentSystem/bookAppointment.jsp`
- **Admin Panel**: `http://localhost:9090/BarberAppointmentSystem/adminLogin.jsp`
  - **Username**: `admin`
  - **Password**: `12345`

---

## 🐳 Docker Deployment

You can run the entire application (Tomcat Web Application + MySQL 8 Database) using **Docker** and **Docker Compose**:

### 1. Run with Docker Compose (Recommended)
```bash
docker-compose up -d --build
```
This automatically:
- Builds the Tomcat webapp container from `Dockerfile`.
- Starts a MySQL 8 container initialized with `schema.sql`.
- Configures environment variables (`DB_HOST=db`, `DB_PORT=3306`, `DB_NAME=barber_db`).

Access the Dockerized app at: `http://localhost:8080`

### 2. Build & Run Dockerfile Manually
```bash
docker build -t barber-app .
docker run -d -p 8080:8080 --name barber_container barber-app
```

---

## 📜 License

This project is open-source and available under the [MIT License](LICENSE).