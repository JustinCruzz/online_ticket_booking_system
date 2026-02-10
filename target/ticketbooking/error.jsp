<!DOCTYPE html>
<html>

<head>
    <title>Error</title>
</head>

<body>

    <h2>❌ Something went wrong</h2>

    <p>
        <%= request.getAttribute("errorMessage") !=null ? request.getAttribute("errorMessage")
            : "Unexpected error occurred." %>
    </p>

    <br>

    <a href="dashboard.jsp">Go Back</a>

</body>

</html>