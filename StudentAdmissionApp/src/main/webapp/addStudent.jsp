<%@ page import="java.util.*, com.example.model.Student" %>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String branch = request.getParameter("branch");

    Student student = new Student(name, email, phone, branch);

    List<Student> studentList = (List<Student>) session.getAttribute("students");
    if (studentList == null) {
        studentList = new ArrayList<>();
    }

    studentList.add(student);
    session.setAttribute("students", studentList);
%>

<html>
<head>
    <title>Student Added</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="form-container">
    <h2>Student Added Successfully!</h2>
    <a href="index.jsp">Add Another Student</a>

    <h3>All Students:</h3>
    <table>
        <tr>
            <th>Name</th><th>Email</th><th>Phone</th><th>Branch</th>
        </tr>
        <%
            for (Student s : studentList) {
        %>
            <tr>
                <td><%= s.getName() %></td>
                <td><%= s.getEmail() %></td>
                <td><%= s.getPhone() %></td>
                <td><%= s.getBranch() %></td>
            </tr>
        <%
            }
        %>
    </table>
</div>
</body>
</html>
