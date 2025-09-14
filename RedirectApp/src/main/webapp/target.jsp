<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Redirect App - Target</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f6d365, #fda085);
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

        h2 {
            font-size: 2.5rem;
            color: #343a40;
        }

        .alert {
            font-size: 1.2rem;
            border-radius: 10px;
        }

        .btn-back {
            background: linear-gradient(to right, #00c9ff, #92fe9d);
            border: none;
            color: #fff;
            padding: 10px 25px;
            font-size: 1rem;
            margin-top: 20px;
            transition: 0.3s ease;
        }

        .btn-back:hover {
            background: linear-gradient(to right, #43e97b, #38f9d7);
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
    <h2 class="mb-4">🎉 You have been redirected to the Target Page!</h2>
    
    <div class="alert alert-success" role="alert">
        ✅ Success! This is your destination after redirection.
    </div>

    <a href="index.jsp">
        <button class="btn-back">🔙 Back to Home</button>
    </a>
</div>

<!-- Footer -->
<footer>
    &copy; 2025 RedirectApp | Powered by JSP and Bootstrap
</footer>

</body>
</html>
