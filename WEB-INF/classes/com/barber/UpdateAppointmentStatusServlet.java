package com.barber;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateAppointmentStatusServlet")
public class UpdateAppointmentStatusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String status = request.getParameter("status");
        String redirect = request.getParameter("redirect");

        if (idStr != null && status != null) {
            try {
                int id = Integer.parseInt(idStr);
                AppointmentDAO.updateStatus(id, status);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        if (redirect != null && !redirect.trim().isEmpty()) {
            response.sendRedirect(redirect);
        } else {
            response.sendRedirect("adminDashboard.jsp");
        }
    }
}
