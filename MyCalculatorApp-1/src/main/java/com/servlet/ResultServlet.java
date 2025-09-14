package com.servlet;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class ResultServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html");

        String num1Str = request.getParameter("num1");
        String num2Str = request.getParameter("num2");

        PrintWriter out = response.getWriter();

        if (num1Str == null || num2Str == null || num1Str.isEmpty() || num2Str.isEmpty()) {
            out.println("<h1>Error: Both numbers must be provided.</h1>");
            out.println("<br><a href='input.html'>Calculate Again</a>");
            return;
        }

        try {
            int num1 = Integer.parseInt(num1Str);
            int num2 = Integer.parseInt(num2Str);
            int sum = num1 + num2;

            out.println("<h1>Result: " + sum + "</h1>");
            out.println("<br><a href='input.html'>Calculate Again</a>");
        } catch (NumberFormatException e) {
            out.println("<h1>Error: Please enter valid numbers only.</h1>");
            out.println("<br><a href='input.html'>Try Again</a>");
        }
    }
}
