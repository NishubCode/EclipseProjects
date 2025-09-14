<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Student Admission</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="form-container">
    <h2>Student Admission Form</h2>
    <form action="addStudent.jsp" method="post">
        <input type="text" name="name" placeholder="Enter Name" required><br>
        <input type="email" name="email" placeholder="Enter Email" required><br>
        <input type="text" name="phone" placeholder="Enter Phone Number" required><br>
        <select name="branch" required>
            <option value="B.Tech">B.Tech</option>
            <option value="BCA">BCA</option>
            <option value="MCA">MCA</option>
            <option value="B.Sc Agriculture">B.Sc Agriculture</option>
        </select><br>
        <button type="submit">Add Student</button>
    </form>
</div>
</body>
</html>
