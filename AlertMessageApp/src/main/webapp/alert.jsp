<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Result</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #74ebd5, #acb6e5);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .result-box {
            background: white;
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
<div class="result-box">
    <% if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) { %>
        <div class="alert alert-danger" role="alert">
            ❌ Username or Password cannot be blank!
        </div>
        <a href="index.jsp" class="btn btn-warning">🔙 Go Back</a>
    <% } else { %>
        <div class="alert alert-success" role="alert">
            ✅ Welcome, <strong><%= username %></strong>!
        </div>
    <% } %>
</div>
</body>
</html>
