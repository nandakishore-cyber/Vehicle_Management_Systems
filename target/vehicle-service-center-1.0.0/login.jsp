<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Vehicle Service Center</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card mt-5">
                <div class="card-body">
                    <h3 class="card-title mb-4">Login</h3>
                    <form action="login" method="post">
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <button type="submit" class="btn btn-primary btn-block">Login</button>
                    </form>
                    <p class="mt-3">Don't have an account? <a href="register.jsp">Register here</a>.</p>
                    <div class="text-success mt-2"><%= request.getParameter("message") != null ? request.getParameter("message") : "" %></div>
                    <div class="text-danger mt-2"><%= request.getParameter("error") != null ? request.getParameter("error") : "" %></div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
