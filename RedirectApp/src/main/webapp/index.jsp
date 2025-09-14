<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Redirect App - Home</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #89f7fe, #66a6ff);
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .navbar {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        .container {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        h1 {
            color: #343a40;
            font-size: 3rem;
        }

        .btn-lg {
            background: linear-gradient(to right, #f7971e, #ffd200);
            border: none;
            color: #fff;
            padding: 12px 30px;
            font-size: 1.2rem;
            transition: 0.3s ease;
        }

        .btn-lg:hover {
            background: linear-gradient(to right, #ff512f, #dd2476);
            color: #fff;
            transform: scale(1.05);
        }

        footer {
            background: #343a40;
            color: #fff;
            text-align: center;
            padding: 10px 0;
            font-size: 14px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">🌈 RedirectApp</a>
    </div>
</nav>

<!-- Main Content -->
<div class="container text-center">
    <h1 class="mb-4">Welcome to RedirectApp</h1>
    <form action="target.jsp" method="get">
        <button type="submit" class="btn btn-lg">🚀 Go to Target Page</button>
    </form>
</div>

<!-- Footer -->
<footer>
    &copy; 2025 RedirectApp | Designed with ❤️ in JSP
</footer>

</body>
</html>
