package com.example;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");

        HttpSession session = request.getSession();
        session.setAttribute("username", username);

        Cookie userCookie = new Cookie("username", username);
        userCookie.setMaxAge(60 * 60);
        response.addCookie(userCookie);

        response.sendRedirect("welcome.jsp");
    }
}
