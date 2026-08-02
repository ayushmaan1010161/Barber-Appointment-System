package com.barber;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {

    public static boolean saveAppointment(Appointment app) {
        String sql = "INSERT INTO appointments (customer_name, customer_phone, barber_name, service, appointment_date, appointment_time, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) return false;
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, app.getCustomerName());
                ps.setString(2, app.getCustomerPhone());
                ps.setString(3, app.getBarberName());
                ps.setString(4, app.getService());
                ps.setDate(5, app.getAppointmentDate());
                ps.setString(6, app.getAppointmentTime());
                ps.setString(7, app.getStatus() != null ? app.getStatus() : "Pending");
                return ps.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static int getTotalAppointmentsCount() {
        String sql = "SELECT COUNT(*) FROM appointments";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static int getTodayBookingsCount() {
        String sql = "SELECT COUNT(*) FROM appointments WHERE appointment_date = CURDATE()";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static int getPendingAppointmentsCount() {
        String sql = "SELECT COUNT(*) FROM appointments WHERE status = 'Pending'";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static List<Appointment> getAllAppointments() {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM appointments ORDER BY id DESC";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Appointment app = new Appointment();
                        app.setId(rs.getInt("id"));
                        app.setCustomerName(rs.getString("customer_name"));
                        app.setCustomerPhone(rs.getString("customer_phone"));
                        app.setBarberName(rs.getString("barber_name"));
                        app.setService(rs.getString("service"));
                        app.setAppointmentDate(rs.getDate("appointment_date"));
                        app.setAppointmentTime(rs.getString("appointment_time"));
                        app.setStatus(rs.getString("status"));
                        app.setCreatedAt(rs.getTimestamp("created_at"));
                        list.add(app);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public static List<Appointment> getRecentAppointments(int limit) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM appointments ORDER BY id DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, limit);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            Appointment app = new Appointment();
                            app.setId(rs.getInt("id"));
                            app.setCustomerName(rs.getString("customer_name"));
                            app.setCustomerPhone(rs.getString("customer_phone"));
                            app.setBarberName(rs.getString("barber_name"));
                            app.setService(rs.getString("service"));
                            app.setAppointmentDate(rs.getDate("appointment_date"));
                            app.setAppointmentTime(rs.getString("appointment_time"));
                            app.setStatus(rs.getString("status"));
                            app.setCreatedAt(rs.getTimestamp("created_at"));
                            list.add(app);
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public static boolean updateStatus(int id, String status) {
        String sql = "UPDATE appointments SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) return false;
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, status);
                ps.setInt(2, id);
                return ps.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean deleteAppointment(int id) {
        String sql = "DELETE FROM appointments WHERE id = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) return false;
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, id);
                return ps.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
