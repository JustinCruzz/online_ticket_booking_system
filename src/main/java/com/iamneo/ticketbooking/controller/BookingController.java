package com.iamneo.ticketbooking.controller;

import java.io.IOException;

import com.iamneo.ticketbooking.dao.BookingDao;
import com.iamneo.ticketbooking.dao.MovieDao;
import com.iamneo.ticketbooking.model.Booking;
import com.iamneo.ticketbooking.model.Movie;
import com.iamneo.ticketbooking.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bookTicket")
public class BookingController extends HttpServlet {

    private BookingDao bookingDao;
    private MovieDao movieDao;

    @Override
    public void init() {
        bookingDao = new BookingDao();
        movieDao = new MovieDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);

            // ✅ check login
            if (session == null || session.getAttribute("loggedUser") == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            User user = (User) session.getAttribute("loggedUser");

            int showId = Integer.parseInt(request.getParameter("showId"));
            int movieId = Integer.parseInt(request.getParameter("movieId"));
            int seats = Integer.parseInt(request.getParameter("seats"));

            // ✅ get movie price
            Movie movie = movieDao.getMovieById(movieId);
            double totalAmount = movie.getPrice() * seats;

            // ✅ prepare booking
            Booking b = new Booking();
            b.setUserId(user.getUserId());
            b.setShowId(showId);
            b.setSeatsBooked(seats);
            b.setTotalAmount(totalAmount);

            boolean status = bookingDao.createBooking(b);

            if (status) {
                response.sendRedirect("success.jsp");
            } else {
                response.sendRedirect("bookTicket.jsp?error=seats");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
