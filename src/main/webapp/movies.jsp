<%@ page import="java.util.*" %>
    <%@ page import="com.iamneo.ticketbooking.dao.MovieDao" %>
        <%@ page import="com.iamneo.ticketbooking.model.Movie" %>

            <!DOCTYPE html>
            <html>

            <head>
                <title>Movies - Online Ticket Booking</title>
                <link rel="stylesheet" type="text/css" href="style.css">
                <style>

                    body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background-color: #f9f9f9;
    margin: 20px;
    color: #333;
}

h2 {
    color: tomato;
    border-bottom: 2px solid tomato;
    padding-bottom: 10px;
}

.back-link {
    display: inline-block;
    margin-bottom: 20px;
    color: #555;
    text-decoration: none;
    font-weight: bold;
}

.back-link:hover {
    color: tomato;
}

/* Table Styling */
table {
    width: 100%;
    border-collapse: collapse; /* Removes double borders */
    background-color: white;
    box-shadow: 0 4px 8px rgba(0,0,0,0.05);
    border-radius: 8px;
    overflow: hidden; /* Ensures corners stay rounded */
}

th {
    background-color: tomato;
    color: white;
    text-align: left;
    padding: 15px;
    text-transform: uppercase;
    font-size: 0.85rem;
    letter-spacing: 1px;
}

td {
    padding: 15px;
    border-bottom: 1px solid #eee;
}

tr:hover {
    background-color: #fff5f4; /* Subtle highlight on hover */
}

tr:last-child td {
    border-bottom: none;
}

/* Price column styling */
td:nth-child(6) {
    font-weight: bold;
    color: #2e7d32; /* Green for price */
}

/* Rating Badge */
.rating-tag {
    background: #ffc107;
    padding: 3px 8px;
    border-radius: 4px;
    font-weight: bold;
    font-size: 0.8rem;
}

/* Button Styling */
button {
    background-color: tomato;
    color: white;
    border: none;
    padding: 8px 16px;
    border-radius: 4px;
    cursor: pointer;
    font-weight: 600;
    transition: background 0.2s;
}

button:hover {
    background-color: #e5533d;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}
                </style>
            </head>

            <body>

                <h2>Available Movies</h2>

                <a href="dashboard.jsp" class="back-link"> Back to Dashboard</a>

                <table>
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Genre</th>
                            <th>Language</th>
                            <th>Duration</th>
                            <th>Rating</th>
                            <th>Price</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% MovieDao dao=new MovieDao(); List<Movie> movies = dao.getAllMovies();
                            for (Movie m : movies) {
                            %>
                            <tr>
                                <td><strong>
                                        <%= m.getTitle() %>
                                    </strong></td>
                                <td>
                                    <%= m.getGenre() %>
                                </td>
                                <td>
                                    <%= m.getLanguage() %>
                                </td>
                                <td>
                                    <%= m.getDurationMinutes() %> mins
                                </td>
                                <td><span class="rating-tag"> <%= m.getRating() %></span></td>
                                <td> <%= m.getPrice() %>
                                </td>
                                <td>
                                    <form action="booktickets.jsp" method="get">
                                        <input type="hidden" name="movieId" value="<%= m.getMovieId() %>">
                                        <button type="submit">Book Ticket</button>
                                    </form>
                                </td>
                            </tr>
                            <% } %>
                    </tbody>
                </table>

            </body>

            </html>