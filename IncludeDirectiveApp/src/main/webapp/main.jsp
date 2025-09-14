<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Include Directive Demo</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #d3f0fa, #dff5eb);
        }
        .card {
            border-radius: 15px;
            padding: 25px;
        }
        .clock {
            font-size: 1.2rem;
            color: #666;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">🌟 IncludeDirectiveApp</a>
  </div>
</nav>

<!-- Main Content -->
<div class="container my-5">
    <div class="card shadow text-center">
        <h2 class="mb-4">📆 JSP Include Directive Demo</h2>

        <!-- Live Clock -->
        <div class="clock mb-3" id="liveClock"></div>

        <!-- Include Date & Time -->
        <%@ include file="data.jsp" %>

        <!-- Refresh Button -->
        <a href="main.jsp" class="btn btn-success mt-3">
            🔁 Refresh Date & Time
        </a>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3">
    &copy; 2025 IncludeDirectiveApp | Developed with ❤️
</footer>

<!-- Scripts -->
<script>
    // Live Clock
    function updateClock() {
        const now = new Date();
        document.getElementById("liveClock").innerText = "⏰ Live Clock: " + now.toLocaleTimeString();
    }
    setInterval(updateClock, 1000);
    updateClock();
</script>

</body>
</html>
