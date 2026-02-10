<%@ page session="true" %>
    <% String username=(String) session.getAttribute("username"); if (username==null) {
        response.sendRedirect("login.jsp"); return; } %>

        <!DOCTYPE html>
        <html>

        <head>
            <title>Dashboard - Ticket Booking</title>
            <link rel="stylesheet" type="text/css" href="dashboard.css">
            <style> 
                body {
    font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    background-color: #fcfcfc;
    margin: 0;
    color: #333;
}

/* Header Area */
header {
    background-color: tomato;
    color: white;
    padding: 1rem 2rem;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.welcome-text {
    font-size: 1.2rem;
    font-weight: 500;
}

/* Logout Button in Header */
.logout-btn {
    color: white;
    text-decoration: none;
    border: 1px solid white;
    padding: 6px 15px;
    border-radius: 20px;
    font-size: 0.9rem;
    transition: all 0.3s;
}

.logout-btn:hover {
    background: white;
    color: tomato;
}

/* Main Content Grid */
.dashboard-container {
    max-width: 900px;
    margin: 50px auto;
    padding: 0 20px;
}

.grid-actions {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
    margin-top: 30px;
}

/* Navigation Cards */
.card {
    background: white;
    border: 1px solid #eee;
    padding: 30px;
    text-align: center;
    border-radius: 12px;
    text-decoration: none;
    color: #333;
    transition: transform 0.2s, box-shadow 0.2s;
    display: block;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(255, 99, 71, 0.15);
    border-color: tomato;
}

.card h3 {
    margin: 0;
    color: tomato;
    font-size: 1.4rem;
}

.card p {
    color: #666;
    margin-top: 10px;
    font-size: 0.9rem;
}
            </style>
        </head>

        <body>

            <header>
                <div class="welcome-text">
                    Ticket<span>Direct</span> | Welcome, <%= username %>
                </div>
                <a href="logout" class="logout-btn">Logout</a>
            </header>

            <div class="dashboard-container">
                <h2>What would you like to do today?</h2>

                <div class="grid-actions">
                    <a href="movies.jsp" class="card">
                        <h3> View Movies</h3>
                        <p>Browse current shows and book your seats.</p>
                    </a>

                    <a href="mybookings.jsp" class="card">
                        <h3> My Bookings</h3>
                        <p>View your ticket history and active reservations.</p>
                    </a>
                </div>
            </div>

        </body>

        </html>