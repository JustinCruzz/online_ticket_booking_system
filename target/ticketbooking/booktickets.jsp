<%@ page import="com.iamneo.ticketbooking.dao.MovieDao" %>
    <%@ page import="com.iamneo.ticketbooking.model.Movie" %>

        <% int movieId=Integer.parseInt(request.getParameter("movieId")); MovieDao dao=new MovieDao(); Movie
            movie=dao.getMovieById(movieId); %>

            <!DOCTYPE html>
            <html>

            <head>
                <title>Book Ticket - <%= movie.getTitle() %>
                </title>
                <link rel="stylesheet" type="text/css" href="style.css">
                <style>
                    body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f4f7f6;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.booking-card {
    background: #fff;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    width: 100%;
    max-width: 450px;
    border-top: 8px solid tomato; /* Decorative top border */
}

h2 {
    text-align: center;
    color: #333;
    margin-bottom: 30px;
}

.movie-display {
    background-color: #fff5f4;
    padding: 15px;
    border-radius: 8px;
    border: 1px dashed tomato;
    margin-bottom: 25px;
    text-align: center;
}

.movie-display b {
    color: tomato;
    font-size: 1.2rem;
}

form {
    display: flex;
    flex-direction: column;
}

label {
    font-weight: 600;
    margin-bottom: 8px;
    color: #555;
}

input[type="text"],
input[type="number"] {
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 20px;
    font-size: 1rem;
}

input:focus {
    border-color: tomato;
    outline: none;
    box-shadow: 0 0 5px rgba(255, 99, 71, 0.3);
}

button {
    background-color: tomato;
    color: white;
    padding: 15px;
    border: none;
    border-radius: 6px;
    font-size: 1rem;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s ease;
    margin-top: 10px;
}

button:hover {
    background-color: #e5533d;
}

.back-link {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #888;
    text-decoration: none;
    font-size: 0.9rem;
}

.back-link:hover {
    color: tomato;
    text-decoration: underline;
}
                </style>
            </head>

            <body>

                <div class="booking-card">
                    <h2>Confirm Your Booking</h2>

                    <div class="movie-display">
                        Selected Movie: <br>
                        <b>
                            <%= movie.getTitle() %>
                        </b>
                    </div>

                    <form action="book" method="post">
                        <input type="hidden" name="movieId" value="<%= movie.getMovieId() %>">

                        <label for="showTime">Preferred Show Time</label>
                        <input type="text" id="showTime" name="showTime" placeholder="YYYY-MM-DD HH:mm:ss" required>

                        <label for="seats">Number of Seats</label>
                        <input type="number" id="seats" name="seats" min="1" max="10" placeholder="Max 10 per booking"
                            required>

                        <button type="submit">Confirm & Pay <%= movie.getPrice() %></button>
                    </form>

                    <a href="movies.jsp" class="back-link"> Change Movie Selection</a>
                </div>

            </body>

            </html>