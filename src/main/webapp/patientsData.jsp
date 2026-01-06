<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Patients</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f7fb;
        margin: 0;
        padding: 0;
        color: #333;
    }

    .container {
        max-width: 1000px;
        background-color: #ffffff;
        margin: 50px auto;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
    }

    h2 {
        text-align: center;
        color: #0a214a;
        font-size: 28px;
        margin-bottom: 25px;
        border-bottom: 3px solid #0a214a;
        display: inline-block;
        padding-bottom: 8px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 25px;
        font-size: 15px;
    }

    th, td {
        padding: 12px 15px;
        text-align: left;
        border-bottom: 1px solid #d6d9de;
    }

    th {
        background-color: #0a214a;
        color: #ffffff;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    tr:nth-child(even) {
        background-color: #f1f4f9;
    }

    tr:hover {
        background-color: #eaf0fa;
        transition: 0.3s;
    }

    a {
        text-decoration: none;
        color: #0a214a;
        font-weight: 600;
    }

    a:hover {
        text-decoration: underline;
        color: #123d7a;
    }

    .footer {
        text-align: center;
        margin-top: 40px;
        font-size: 13px;
        color: #666;
    }
</style>
</head>

<body>
    <div class="container">
        <h2>All Patients</h2>

        <%
        try {
            // Load driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to DB
            Connection connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/patientManagement", "root", "Vipinteja@2025");

            // SQL query
            PreparedStatement statement = connection.prepareStatement("SELECT * FROM patients");
            ResultSet set = statement.executeQuery();
        %>

        <table>
            <tr>
                <th>Patient ID</th>
                <th>Name</th>
                <th>Address</th>
                <th>Age</th>
                <th>Mobile</th>
                <th>Doctor</th>
                <th>Department</th>
                <th>Medical Details</th>
                <th>Billing Details</th>
            </tr>

            <%
            while (set.next()) {
            %>
            <tr>
                <td><%= set.getInt("patientId") %></td>
                <td><%= set.getString("name") %></td>
                <td><%= set.getString("address") %></td>
                <td><%= set.getInt("age") %></td>
                <td><%= set.getLong("mobileNumber") %></td>
                <td><%= set.getString("doctor") %></td>
                <td><%= set.getString("department") %></td>
                <td>
                    <a href="medicalDetails.jsp?patientId=<%= set.getInt("patientId") %>">View</a>
                </td>
                <td>
                    <a href="billingDetails.jsp?patientId=<%= set.getInt("patientId") %>">View</a>
                </td>
            </tr>
            <%
            }

            connection.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
        %>
        </table>

        <div class="footer">
            © 2025 Patient Management System | All Rights Reserved
        </div>
    </div>
</body>
</html>
