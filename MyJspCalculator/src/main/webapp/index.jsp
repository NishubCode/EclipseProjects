<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>JSP Calculator</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(120deg, #89f7fe 0%, #66a6ff 100%);
            height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .calc-box {
            background-color: #ffffff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            width: 300px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        label {
            display: block;
            font-weight: bold;
            color: #444;
            margin-top: 10px;
        }

        input[type="text"], select {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }

        .submit-btn {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            border: none;
            background-color: #2196f3;
            color: white;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .submit-btn:hover {
            background-color: #0b7dda;
        }
    </style>
</head>
<body>
    <div class="calc-box">
        <h2>Simple JSP Calculator</h2>
        <form action="result.jsp" method="post">
            <label>Enter Number 1:</label>
            <input type="text" name="num1" required>

            <label>Enter Number 2:</label>
            <input type="text" name="num2" required>

            <label>Select Operation:</label>
            <select name="operation" required>
                <option value="">-- Select --</option>
                <option value="Add">Addition</option>
                <option value="Sub">Subtraction</option>
                <option value="Mul">Multiplication</option>
                <option value="Div">Division</option>
            </select>

            <button type="submit" class="submit-btn">Calculate</button>
            
        </form>
        <script>
    function validateForm() {
        var n1 = document.forms["calcForm"]["num1"].value;
        var n2 = document.forms["calcForm"]["num2"].value;
        if (n1 === "" || n2 === "") {
            alert("Please enter both numbers");
            return false;
        }
        return true;
    }
</script>
        
    </div>
</body>
</html>
