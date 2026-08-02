package com.barber;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String customerName = request.getParameter("customerName");
        String customerPhone = request.getParameter("customerPhone");
        String barberName = request.getParameter("barberName");
        String service = request.getParameter("service");
        String dateStr = request.getParameter("appointmentDate");
        String appointmentTime = request.getParameter("appointmentTime");

        if (customerName == null || customerName.trim().isEmpty() ||
            customerPhone == null || customerPhone.trim().isEmpty() ||
            barberName == null || barberName.trim().isEmpty() ||
            service == null || service.trim().isEmpty() ||
            dateStr == null || dateStr.trim().isEmpty() ||
            appointmentTime == null || appointmentTime.trim().isEmpty()) {
            response.sendRedirect("bookAppointment.jsp?error=missing_fields");
            return;
        }

        try {
            Date appointmentDate = Date.valueOf(dateStr);
            Appointment app = new Appointment();
            app.setCustomerName(customerName);
            app.setCustomerPhone(customerPhone);
            app.setBarberName(barberName);
            app.setService(service);
            app.setAppointmentDate(appointmentDate);
            app.setAppointmentTime(appointmentTime);
            app.setStatus("Pending");

            boolean success = AppointmentDAO.saveAppointment(app);
            if (success) {
                response.sendRedirect("bookAppointment.jsp?msg=success");
            } else {
                response.sendRedirect("bookAppointment.jsp?error=failed");
            }
        } catch (IllegalArgumentException e) {
            response.sendRedirect("bookAppointment.jsp?error=invalid_date");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
