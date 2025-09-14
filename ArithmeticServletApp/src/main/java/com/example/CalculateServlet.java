package com.example;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class CalculateServlet extends HttpServlet {

    // Handle POST (form submission)
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        double num1 = Double.parseDouble(request.getParameter("num1"));
        double num2 = Double.parseDouble(request.getParameter("num2"));
        String operation = request.getParameter("operation");
        double result = 0;

        switch (operation) {
            case "add": result = num1 + num2; break;
            case "subtract": result = num1 - num2; break;
            case "multiply": result = num1 * num2; break;
            case "divide": 
                result = (num2 != 0) ? num1 / num2 : Double.NaN;
                break;
        }

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<h2>Result: " + result + "</h2>");
    }

    // Handle GET (when you visit the servlet URL directly)
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><body>");
        out.println("<h2>Arithmetic Operation Servlet</h2>");
        out.println("<form method='post' action='CalculateServlet'>");
        out.println("Number 1: <input type='text' name='num1'><br>");
        out.println("Number 2: <input type='text' name='num2'><br>");
        out.println("Operation: ");
        out.println("<select name='operation'>");
        out.println("<option value='add'>Add</option>");
        out.println("<option value='subtract'>Subtract</option>");
        out.println("<option value='multiply'>Multiply</option>");
        out.println("<option value='divide'>Divide</option>");
        out.println("</select><br><br>");
        out.println("<input type='submit' value='Calculate'>");
        out.println("</form>");
        out.println("</body></html>");
    }
}
