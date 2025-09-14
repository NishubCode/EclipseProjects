package com.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;

public class DemoServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response)
        throws IOException, ServletException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<h2>This is First Servlet (DemoServlet)</h2>");
    }
}