<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Billing Report</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f7fb;
        margin: 0;
        padding: 0;
        color: #333;
    }

    .container {
        max-width: 900px;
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
        margin-top: 20px;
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

    .total-row {
        background-color: #0a214a;
        color: white;
        font-weight: bold;
        text-align: right;
    }

    .footer {
        text-align: center;
        margin-top: 40px;
        font-size: 13px;
        color: #666;
    }

    .btn-back {
        display: inline-block;
        text-decoration: none;
        color: white;
        background-color: #0a214a;
        padding: 10px 18px;
        border-radius: 5px;
        font-size: 14px;
        transition: background-color 0.3s ease;
        margin-bottom: 20px;
    }

    .btn-back:hover {
        background-color: #123d7a;
    }

</style>
</head>
<body>
    <div class="container">
        <h2>Patient Billing Report</h2>
        <br>
        <a href="allPatients.jsp" class="btn-back">← Back to Patients</a>

        <%
        int totalBill = 0;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/patientManagement", "root", "Vipinteja@2025");

            PreparedStatement statement = connection.prepareStatement("SELECT * FROM patients WHERE patientId = ?");
            statement.setInt(1, Integer.parseInt(request.getParameter("patientId")));
            ResultSet set = statement.executeQuery();
        %>

        <table>
            <tr>
                <th>Name</th>
                <th>Address</th>
                <th>Age</th>
                <th>Mobile</th>
                <th>Doctor</th>
                <th>Department</th>
                <th>Bills</th>
                <th>Room Number</th>
                <th>Insurance</th>
            </tr>

            <%
            while (set.next()) {
                int bill = set.getInt("bills");
                totalBill += bill;
            %>
            <tr>
                <td><%= set.getString("name") %></td>
                <td><%= set.getString("address") %></td>
                <td><%= set.getInt("age") %></td>
                <td><%= set.getLong("mobileNumber") %></td>
                <td><%= set.getString("doctor") %></td>
                <td><%= set.getString("department") %></td>
                <td>₹ <%= bill %></td>
                <td><%= set.getInt("roomNumber") %></td>
                <td><%= set.getString("insuranceAvailable") %></td>
            </tr>
            <%
            }
            connection.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
        %>

        <tr class="total-row">
            <td colspan="6">Total Bill</td>
            <td colspan="3">₹ <%= totalBill %></td>
        </tr>
        </table>

        <div class="footer">
            © 2025 Patient Management System | Confidential Report
        </div>
    </div>
</body>
</html>
