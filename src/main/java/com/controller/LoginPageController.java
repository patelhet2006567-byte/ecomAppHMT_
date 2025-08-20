package com.controller;

import java.io.IOException;
import java.sql.*;

import com.util.Dbconnection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;




@WebServlet("/LoginPageController")
public class LoginPageController extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        boolean isError = false;

        // Validate Email
        if (email == null || email.isBlank()) {
            isError = true;
            request.setAttribute("EmailError", "Enter your Email");
        } 
        else if (!email.matches("^[\\w.-]+@[\\w.-]+\\.[A-Za-z]{2,6}$")) {
            isError = true;
            request.setAttribute("EmailError", "Enter a valid Email Address");
        }

        // Validate Password
        if (password == null || password.isBlank()) {
            isError = true;
            request.setAttribute("PasswordError", "Enter your Password");
        } else if (password.length() < 6) {
            isError = true;
            request.setAttribute("PasswordError", "Password must be at least 6 characters");
        }

        if (isError) {
           
            RequestDispatcher rd = request.getRequestDispatcher("LoginPage.jsp");
            rd.forward(request, response);
        } else {
           
            try {
                Connection conn = Dbconnection.getConnection();
                
                String query = "SELECT * FROM users WHERE email = ? AND password = ?";
                
                PreparedStatement pstmt = conn.prepareStatement(query);
                pstmt.setString(1, email);
                pstmt.setString(2, password);
                ResultSet rs = pstmt.executeQuery();
                HttpSession session = request.getSession();
                
                if(rs.next()) {
        			
        			String role = rs.getString("role");
        		
        			int userId = rs.getInt("userId");
        			
                    session.setAttribute("userId", userId);

                    if ("admin".equalsIgnoreCase(role)) {
                    	
                        response.sendRedirect("AdminHome.jsp");
                        
                    } else if ("user".equalsIgnoreCase(role)) {
                    	
                        response.sendRedirect("CustomerHome.jsp");
                        
                    }
                    
        			} else {
        				// Invalid credentials
        				response.sendRedirect("Login.jsp");
        			}
        		


            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}