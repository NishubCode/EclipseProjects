package com.servlet;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class Demo extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response)
        throws IOException, ServletException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<h2>This is First Servlet (DemoServlet)</h2>");
        out.println("<a href='second'>Click here to go to Second Servlet</a>");
    }
}
