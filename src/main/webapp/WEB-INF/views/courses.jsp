<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Course Management</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #333;
        }

        .wrapper {
            width: 1100px;
            display: grid;
            grid-template-columns: 380px 1fr;
            gap: 30px;
            padding: 30px;
        }

        .card {
            background: #ffffffcc;
            border-radius: 15px;
            padding: 28px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.25);
        }

        .card h2 {
            font-size: 22px;
            margin-bottom: 20px;
            text-align: center;
            color: #2c3e50;
        }

        label {
            font-size: 13px;
            opacity: 0.8;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 6px 0 18px;
            background: #f0f0f0;
            border: 1px solid #ccc;
            border-radius: 10px;
            color: #333;
            font-size: 14px;
            transition: background 0.3s, border 0.3s;
        }

        input:focus {
            outline: none;
            background: #e8f0fe;
            border-color: #4a90e2;
        }

        button {
            width: 100%;
            padding: 13px;
            border: none;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            color: #fff;
            background: linear-gradient(135deg, #6a85ff, #8fd3f4);
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(106,133,255,0.5);
        }

        .table-card h2 {
            text-align: left;
            color: #2c3e50;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 18px;
        }

        th {
            text-align: left;
            padding: 14px;
            font-size: 13px;
            text-transform: uppercase;
            opacity: 0.8;
            border-bottom: 2px solid #4a90e2;
            color: #34495e;
        }

        td {
            padding: 14px;
            font-size: 14px;
            border-bottom: 1px solid #ddd;
            color: #2c3e50;
        }

        tr:hover td {
            background: #f1f5f8;
        }

        .action a {
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
            margin-right: 12px;
        }

        .edit {
            color: #4a90e2;
        }

        .delete {
            color: #e74c3c;
        }

        .action a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="wrapper">

    <!-- LEFT: COURSE FORM -->
    <div class="card">
        <h2>📚 Course Entry</h2>

        <form action="${course.id == 0 ? '/courses/add' : '/courses/update'}" method="post">
            <input type="hidden" name="id" value="${course.id}">

            <label>Course Code</label>
            <input type="text"
                   name="courseCode"
                   value="${course.courseCode}"
                   placeholder="CS101"
                   required>

            <label>Course Name</label>
            <input type="text"
                   name="courseName"
                   value="${course.courseName}"
                   placeholder="Data Structures"
                   required>

            <button type="submit">
                ${course.id == 0 ? 'Add Course' : 'Update Course'}
            </button>
        </form>
    </div>

    <!-- RIGHT: COURSE TABLE -->
    <div class="card table-card">
        <h2>📋 Available Courses</h2>

        <table>
            <tr>
                <th>ID</th>
                <th>Course Code</th>
                <th>Course Name</th>
                <th>Actions</th>
            </tr>

            <%
                java.util.List<com.example.demo.model.Course> list =
                        (java.util.List<com.example.demo.model.Course>) request.getAttribute("courses");

                if (list != null) {
                    for (com.example.demo.model.Course c : list) {
            %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getCourseCode() %></td>
                <td><%= c.getCourseName() %></td>
                <td class="action">
                    <a class="edit" href="/courses/edit/<%= c.getId() %>">Edit</a>
                    <a class="delete"
                       href="/courses/delete/<%= c.getId() %>"
                       onclick="return confirm('Delete this course?');">
                        Delete
                    </a>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
    </div>

</div>

</body>
</html>
