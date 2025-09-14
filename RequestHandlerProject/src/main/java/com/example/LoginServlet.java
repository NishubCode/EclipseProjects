package com.example;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if(email.equals("nishu@gmail.com") && password.equals("1234")) {
            // Login success: show welcome + 2 links
            response.setContentType("text/html");
            response.getWriter().println("<h2>Welcome to servlet page ✅</h2>");
            response.getWriter().println("<a href='first'>Go to First Servlet</a><br>");
            response.getWriter().println("<a href='second'>Go to Second Servlet</a>");
        } else {
            response.setContentType("text/html");
            response.getWriter().println("<h3>❌ Invalid email or password!</h3>");
            response.getWriter().println("<a href='index.html'>Try Again</a>");
            
        }
    }
}
