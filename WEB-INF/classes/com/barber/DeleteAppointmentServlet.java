package com.barber;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteAppointmentServlet")
public class DeleteAppointmentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String redirect = request.getParameter("redirect");

        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                AppointmentDAO.deleteAppointment(id);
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
