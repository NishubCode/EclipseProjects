<%@ page import="java.util.Date" %>
<%
    Date currentDate = new Date();
%>
<div class="alert alert-primary text-center shadow-sm">
    <strong>Current Date & Time:</strong> <%= currentDate.toString() %>
</div>
