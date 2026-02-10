package com.iamneo.ticketbooking.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.iamneo.ticketbooking.model.Movie;
import com.iamneo.ticketbooking.util.DBUtil;

public class MovieDao {

    // ✅ Get all movies
    public List<Movie> getAllMovies() throws Exception {

        List<Movie> list = new ArrayList<>();

        String sql = "SELECT * FROM movies";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Movie m = new Movie();

                m.setMovieId(rs.getInt("movie_id"));
                m.setTitle(rs.getString("title"));
                m.setGenre(rs.getString("genre"));
                m.setDurationMinutes(rs.getInt("duration_minutes"));
                m.setLanguage(rs.getString("language"));
                m.setRating(rs.getString("rating"));
                m.setPrice(rs.getDouble("price"));

                list.add(m);
            }
        }

        return list;
    }

    // ✅ Get movie by ID
    public Movie getMovieById(int id) throws Exception {

        String sql = "SELECT * FROM movies WHERE movie_id=?";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Movie m = new Movie();

                m.setMovieId(rs.getInt("movie_id"));
                m.setTitle(rs.getString("title"));
                m.setGenre(rs.getString("genre"));
                m.setDurationMinutes(rs.getInt("duration_minutes"));
                m.setLanguage(rs.getString("language"));
                m.setRating(rs.getString("rating"));
                m.setPrice(rs.getDouble("price"));

                return m;
            }
        }

        return null;
    }

    // ✅ Add movie (Admin feature)
    public boolean addMovie(Movie m) throws Exception {

        String sql = "INSERT INTO movies(title,genre,duration_minutes,language,rating,price) VALUES(?,?,?,?,?,?)";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, m.getTitle());
            ps.setString(2, m.getGenre());
            ps.setInt(3, m.getDurationMinutes());
            ps.setString(4, m.getLanguage());
            ps.setString(5, m.getRating());
            ps.setDouble(6, m.getPrice());

            return ps.executeUpdate() > 0;
        }
    }
}
