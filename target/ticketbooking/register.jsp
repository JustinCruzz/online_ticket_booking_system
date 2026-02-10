<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Register - Online Ticket Booking</title>
        <link rel="stylesheet" type="text/css" href="style.css">
        <style> body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background-color: #f0f2f5;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
}

.auth-container {
    background: #ffffff;
    padding: 30px 40px;
    border-radius: 10px;
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
    width: 100%;
    max-width: 400px;
}

h2 {
    text-align: center;
    color: #1a1a1a;
    margin-bottom: 20px;
}

.error-msg {
    color: #d93025;
    background: #fde7e9;
    padding: 10px;
    border-radius: 5px;
    font-size: 0.9em;
    text-align: center;
    margin-bottom: 15px;
}

form {
    display: flex;
    flex-direction: column;
}

label {
    margin-bottom: 5px;
    font-weight: 600;
    color: #555;
    font-size: 0.9em;
}

input {
    padding: 12px;
    margin-bottom: 18px;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-size: 16px;
    transition: border-color 0.3s ease;
}

input:focus {
    outline: none;
    border-color: #007bff;
    box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.1);
}

button {
    background-color: #007bff;
    color: white;
    padding: 12px;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s ease;
}

button:hover {
    background-color: #0056b3;
}

.footer-link {
    text-align: center;
    margin-top: 20px;
    font-size: 0.9em;
}

.footer-link a {
    color: #007bff;
    text-decoration: none;
}

.footer-link a:hover {
    text-decoration: underline;
}</style>
    </head>

    <body>

        <div class="auth-container">
            <h2>User Registration</h2>

            <%-- error message --%>
                <% if (request.getParameter("error") !=null) { %>
                    <div class="error-msg">Registration failed. Try again.</div>
                    <% } %>

                        <form action="register" method="post">
                            <label>Full Name</label>
                            <input type="text" name="name" placeholder="John Doe" required>

                            <label>Email Address</label>
                            <input type="email" name="email" placeholder="name@example.com" required>

                            <label>Password</label>
                            <input type="password" name="password" placeholder="Create a password" required>

                            <label>Phone Number</label>
                            <input type="text" name="phone" placeholder="Optional">

                            <button type="submit">Create Account</button>
                        </form>

                        <div class="footer-link">
                            Already have an account? <a href="login.jsp">Login here</a>
                        </div>
        </div>

    </body>

    </html>