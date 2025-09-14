package App.servlet;


import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.http.*;

public class EOChack extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            double num1 = Double.parseDouble(request.getParameter("num1"));
            double num2 = Double.parseDouble(request.getParameter("num2"));
            String operator = request.getParameter("operator");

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
                    out.println("<h3 style='color:red;'>Invalid operator selected.</h3>");
                    return;
            }

            out.println("<h2>Result: " + result + "</h2>");

        } catch (NumberFormatException e) {
            out.println("<h3 style='color:red;'>Invalid input. Please enter valid numbers.</h3>");
        }
    }
}
