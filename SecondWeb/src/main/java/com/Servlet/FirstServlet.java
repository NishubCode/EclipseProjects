package com.Servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;

public class FirstServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response)
        throws IOException, ServletException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<h2>This is First Servlet (FirstServlet)</h2>");
    }
}