<%@ page session="true" import="jakarta.servlet.http.*,jakarta.servlet.*" %>

<%
    HttpSession session = request.getSession(false);
    String username = null;

    if (session != null) {
        username = (String) session.getAttribute("username");
    }

    if (username == null) {
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if (c.getName().equals("username")) {
                    username = c.getValue();
                    break;
                }
            }
        }
    }

    if (username == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<html>
<head><title>Welcome</title></head>
<body>
    <h2>Welcome, <%= username %>!</h2>
    <form action="logout" method="post">
        <input type="submit" value="Logout">
    </form>
</body>
</html>
