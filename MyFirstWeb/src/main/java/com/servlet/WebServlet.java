package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class WebServlet extends HttpServlet {
    @Override
    public void service(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        try {
            double num1 = Double.parseDouble(req.getParameter("num1"));
            double num2 = Double.parseDouble(req.getParameter("num2"));
            String operator = req.getParameter("operator");

            double result = 0;

            switch (operator) {
                case "+":
                    result = num1 + num2;
                    break;
                case "-":
                    result = num1 - num2;
                    break;
                case "*":
                    result = num1 * num2;
                    break;
                case "/":
                    if (num2 == 0) {
                        out.println("<h3 style='color:red;'>Cannot divide by zero.</h3>");
                        return;
                    }
                    result = num1 / num2;
                    break;
                default:
                    out.println("<h3 style='color:red;'>Invalid operator.</h3>");
                    return;
            }

            out.println("<h2>The Result is: " + result + "</h2>");
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: Please enter valid inputs.</h3>");
        } finally {
            out.close();
        }
    }
}
