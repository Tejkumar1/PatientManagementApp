package com.addpatient;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addPatient")
public class AddPatient extends HttpServlet {
        @Override
        protected void doPost(HttpServletRequest req, HttpServletResponse resp) {
        	
        	
        	try {

    			// driver setup
    			Class.forName("com.mysql.cj.jdbc.Driver");
    			// established the connection
    			Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/patientManagement","root","Vipinteja@2025");
    			// prepared the query
    			PreparedStatement statement = connection.prepareStatement(
    					"insert into patients (patientId,name,age,mobileNumber,address,department,doctor,medicine1,medicine2,medicine3,medicine4,medicine5,bills,roomNumber,insuranceAvailable) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
    			statement.setInt(1, Integer.parseInt(req.getParameter("id")));
    			statement.setString(2, req.getParameter("name"));
    			statement.setInt(3, Integer.parseInt(req.getParameter("age")));
    			statement.setInt(4, Integer.parseInt(req.getParameter("number")));
    			
    	
    	            statement.setString(5, req.getParameter("address"));
    	            statement.setString(6, req.getParameter("department"));
    	            statement.setString(7, req.getParameter("doctor"));
    	            statement.setString(8, req.getParameter("Medicine1"));
    	            statement.setString(9, req.getParameter("Medicine2"));
    	            statement.setString(10, req.getParameter("Medicine3"));
    	            statement.setString(11, req.getParameter("Medicine4"));
    	            statement.setString(12, req.getParameter("Medicine5"));
    	            statement.setDouble(13, Integer.parseInt(req.getParameter("bills")));
    	            statement.setString(14, req.getParameter("room"));
    	            statement.setString(15, req.getParameter("insurance"));
    			int rowsAffected = statement.executeUpdate();
    			if (rowsAffected > 0) {
    				PrintWriter writer = resp.getWriter();
    				resp.sendRedirect("addpatient.html");
    			} else {
    				PrintWriter writer = resp.getWriter();
    				writer.write("something went wrong");
    			}

    		} catch (Exception e) {
    System.err.println(e);
    		}
        }
}




