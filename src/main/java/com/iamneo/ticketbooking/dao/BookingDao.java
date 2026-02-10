package com.iamneo.ticketbooking.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.iamneo.ticketbooking.model.Booking;
import com.iamneo.ticketbooking.util.DBUtil;

public class BookingDao {

    // ✅ Create booking with seat validation + transaction
    public boolean createBooking(Booking b) throws Exception {

        Connection con = null;

        try {
            con = DBUtil.getConnection();
            con.setAutoCommit(false);

            // 1️⃣ Check available seats
            String seatCheckSql = "SELECT available_seats FROM shows WHERE show_id=?";
            PreparedStatement checkPs = con.prepareStatement(seatCheckSql);
            checkPs.setInt(1, b.getShowId());

            ResultSet rs = checkPs.executeQuery();

            if (!rs.next()) {
                return false; // show not found
            }

            int available = rs.getInt("available_seats");

            if (available < b.getSeatsBooked()) {
                return false; // not enough seats
            }

            // 2️⃣ Insert booking
            String insertSql =
                    "INSERT INTO bookings(user_id,show_id,seats_booked,total_amount) VALUES(?,?,?,?)";

            PreparedStatement insertPs = con.prepareStatement(insertSql);
            insertPs.setInt(1, b.getUserId());
            insertPs.setInt(2, b.getShowId());
            insertPs.setInt(3, b.getSeatsBooked());
            insertPs.setDouble(4, b.getTotalAmount());

            insertPs.executeUpdate();

            // 3️⃣ Update seats
            String updateSql =
                    "UPDATE shows SET available_seats = available_seats - ? WHERE show_id=?";

            PreparedStatement updatePs = con.prepareStatement(updateSql);
            updatePs.setInt(1, b.getSeatsBooked());
            updatePs.setInt(2, b.getShowId());
            updatePs.executeUpdate();

            con.commit();
            return true;

        } catch (Exception e) {
            if (con != null) con.rollback();
            throw e;
        } finally {
            if (con != null) con.close();
        }
    }
}
