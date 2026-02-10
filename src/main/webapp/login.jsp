<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - Online Ticket Booking</title>
        <style>body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f4f7f6;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.login-container {
    background: #ffffff;
    padding: 40px;
    border-radius: 8px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    width: 100%;
    max-width: 400px;
}

h2 {
    text-align: center;
    color: #333;
    margin-bottom: 24px;
}

.error-msg {
    background-color: #ffebee;
    color: #c62828;
    padding: 10px;
    border-radius: 4px;
    font-size: 14px;
    text-align: center;
    margin-bottom: 15px;
}

label {
    display: block;
    margin-bottom: 5px;
    color: #666;
    font-weight: 600;
}

input[type="email"],
input[type="password"] {
    width: 100%;
    padding: 12px;
    margin-bottom: 20px;
    border: 1px solid #ddd;
    border-radius: 4px;
    box-sizing: border-box; /* Ensures padding doesn't affect width */
    font-size: 16px;
}

input:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 5px rgba(0, 123, 255, 0.2);
}

button {
    width: 100%;
    padding: 12px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 4px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: background-color 0.3s;
}

button:hover {
    background-color: #0056b3;
}

.footer-link {
    text-align: center;
    margin-top: 20px;
    font-size: 14px;
}

.footer-link a {
    color: #007bff;
    text-decoration: none;
}

.footer-link a:hover {
    text-decoration: underline;
}
</style>
    </head>

    <body>

        <div class="login-container">
            <h2>User Login</h2>

            <%-- show error message --%>
                <% if (request.getParameter("error") !=null) { %>
                    <div class="error-msg">Invalid email or password</div>
                    <% } %>

                        <form action="login" method="post">
                            <label>Email</label>
                            <input type="email" name="email" placeholder="Enter your email" required>

                            <label>Password</label>
                            <input type="password" name="password" placeholder="Enter your password" required>

                            <button type="submit">Login</button>
                        </form>

                        <div class="footer-link">
                            <p>New user? <a href="register.jsp">Register here</a></p>
                        </div>
        </div>

    </body>

    </html>