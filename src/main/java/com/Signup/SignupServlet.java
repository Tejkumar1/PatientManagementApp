package com.Signup;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/signupp")
public class SignupServlet extends HttpServlet {
	
	

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		  
		

		try {
			// driver setup
			Class.forName("com.mysql.cj.jdbc.Driver");
			//established the connection
			Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/patientManagement","root","Vipinteja@2025");
			// prepared the query 
			PreparedStatement statement = connection
					.prepareStatement("select * from authenticate where email = ? and password = ?");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		statement.setString(1,email);
		statement.setString(2, password);
		
		 ResultSet rs = statement.executeQuery();

         PrintWriter writer = resp.getWriter();
         resp.setContentType("text/html");

         if (rs.next()) {
             writer.write("<h3>Signed up successfully!</h3>");
         } else {
             writer.write("<h3>Invalid email or password.</h3>");
         }

         rs.close();
         statement.close();
         connection.close();

     } catch (Exception e) {
         e.printStackTrace();
         resp.getWriter().write("Error: " + e.getMessage());
     }
		
	}

}

    
