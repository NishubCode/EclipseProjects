<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Student Info</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- ✅ Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(270deg, #ffecd2, #fcb69f);
            background-size: 400% 400%;
            animation: gradientFlow 15s ease infinite;
            font-family: 'Segoe UI', sans-serif;
            padding-top: 50px;
        }

        @keyframes gradientFlow {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        .card {
            background-color: #ffffffcc;
            border: none;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .card-title {
            color: #e67e22;
            font-weight: bold;
        }

        .lang-btn {
            position: absolute;
            top: 10px;
            right: 20px;
        }

        .btn-print {
            background-color: #007bff;
            color: white;
        }

        .btn-print:hover {
            background-color: #0056b3;
        }

        .btn-show {
            background-color: #28a745;
            color: white;
        }

        .btn-show:hover {
            background-color: #1e7e34;
        }

        .btn-back {
            background-color: #6c757d;
            color: white;
        }

        .btn-back:hover {
            background-color: #5a6268;
        }

        .profile-img {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 50%;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<!-- 🌍 Language Switch -->
<div class="lang-btn">
    <select id="languageSelect" class="form-select form-select-sm" onchange="changeLanguage(this.value)">
        <option value="en" selected>English</option>
        <option value="hi">हिन्दी</option>
    </select>
</div>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <!-- 🧾 Student Input Form -->
            <form id="studentForm" onsubmit="event.preventDefault(); showDetails();">
                <div class="card text-center p-4">
                    <div class="card-body">
                        <h2 class="card-title" id="title">🎓 Student Details</h2>
                        <hr>
                        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="profile-img" alt="Student Image" />

                        <div class="mb-3 text-start">
                            <label class="form-label"><strong id="labelName">Name</strong></label>
                            <input type="text" class="form-control" id="nameInput" required>
                        </div>
                        <div class="mb-3 text-start">
                            <label class="form-label"><strong id="labelAge">Age</strong></label>
                            <input type="number" class="form-control" id="ageInput" required>
                        </div>
                        <div class="mb-3 text-start">
                            <label class="form-label"><strong id="labelCourse">Course</strong></label>
                            <input type="text" class="form-control" id="courseInput" required>
                        </div>

                        <button type="submit" class="btn btn-show mb-2" id="btnSubmit">Show Details</button>
                        <button type="button" class="btn btn-print" onclick="window.print()">🖨️ Print</button>
                    </div>
                </div>
            </form>

            <!-- 📋 Output Card -->
            <div id="outputCard" style="display:none;" class="card text-center p-4 mt-4">
                <div class="card-body">
                    <h2 class="card-title" id="title2">🎓 Student Details</h2>
                    <hr>
                    <img src="https://i.ibb.co/3W5K4cR/profile.png" class="profile-img" alt="Student Image" />
                    <p><strong id="outNameLabel">Name:</strong> <span id="outName"></span></p>
                    <p><strong id="outAgeLabel">Age:</strong> <span id="outAge"></span></p>
                    <p><strong id="outCourseLabel">Course:</strong> <span id="outCourse"></span></p>

                    <!-- 🔁 Back Button -->
                    <button class="btn btn-back mt-2" onclick="goBack()">🔙 Go Back</button>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // 📋 Show student info
    function showDetails() {
        const name = document.getElementById('nameInput').value;
        const age = document.getElementById('ageInput').value;
        const course = document.getElementById('courseInput').value;

        document.getElementById('outName').innerText = name;
        document.getElementById('outAge').innerText = age;
        document.getElementById('outCourse').innerText = course;

        document.getElementById('studentForm').style.display = 'none';
        document.getElementById('outputCard').style.display = 'block';
    }

    // 🔁 Go back to form
    function goBack() {
        document.getElementById('studentForm').style.display = 'block';
        document.getElementById('outputCard').style.display = 'none';
    }

    // 🌍 Language switcher
    function changeLanguage(lang) {
        if (lang === 'hi') {
            document.getElementById('title').innerText = '🎓 छात्र विवरण';
            document.getElementById('title2').innerText = '🎓 छात्र विवरण';
            document.getElementById('labelName').innerText = 'नाम';
            document.getElementById('labelAge').innerText = 'उम्र';
            document.getElementById('labelCourse').innerText = 'पाठ्यक्रम';
            document.getElementById('btnSubmit').innerText = 'जानकारी दिखाएं';
            document.getElementById('outNameLabel').innerText = 'नाम:';
            document.getElementById('outAgeLabel').innerText = 'उम्र:';
            document.getElementById('outCourseLabel').innerText = 'पाठ्यक्रम:';
        } else {
            document.getElementById('title').innerText = '🎓 Student Details';
            document.getElementById('title2').innerText = '🎓 Student Details';
            document.getElementById('labelName').innerText = 'Name';
            document.getElementById('labelAge').innerText = 'Age';
            document.getElementById('labelCourse').innerText = 'Course';
            document.getElementById('btnSubmit').innerText = 'Show Details';
            document.getElementById('outNameLabel').innerText = 'Name:';
            document.getElementById('outAgeLabel').innerText = 'Age:';
            document.getElementById('outCourseLabel').innerText = 'Course:';
        }
    }
</script>

</body>
</html>
