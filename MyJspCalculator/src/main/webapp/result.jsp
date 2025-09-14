<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Result</title>
</head>
<body>
    <%
        double n1 = Double.parseDouble(request.getParameter("num1"));
        double n2 = Double.parseDouble(request.getParameter("num2"));
        String op = request.getParameter("operation");
        double result = 0;
        String message = "";

        switch(op) {
            case "Add":
                result = n1 + n2;
                message = "Addition";
                break;
            case "Sub":
                result = n1 - n2;
                message = "Subtraction";
                break;
            case "Mul":
                result = n1 * n2;
                message = "Multiplication";
                break;
            case "Div":
                if (n2 != 0) {
                    result = n1 / n2;
                    message = "Division";
                } else {
                    message = "Cannot divide by zero!";
                }
                break;
        }
    %>
    <h2>Result Page</h2>
    <p><strong><%= message %></strong>: 
    <%= (message.contains("Cannot")) ? message : result %></p>

    <a href="index.jsp">Back to Calculator</a>
</body>
</html>
