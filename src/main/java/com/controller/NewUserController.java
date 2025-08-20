package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import com.util.Dbconnection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/NewUserController")
public class NewUserController extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // 📝 Get form data
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String contactNum = request.getParameter("contactNum");
        String role = request.getParameter("role");

        boolean isError = false;

        // ✅ Validate First Name
        if (firstName == null || firstName.isBlank()) {
            isError = true;
            request.setAttribute("FirstNameError", "Enter your First Name");
        } else if (!firstName.matches("[a-zA-Z ]+")) {
            isError = true;
            request.setAttribute("FirstNameError", "Only letters and spaces allowed");
        }

        // ✅ Validate Last Name
        if (lastName == null || lastName.isBlank()) {
            isError = true;
            request.setAttribute("LastNameError", "Enter your Last Name");
        } else if (!lastName.matches("[a-zA-Z ]+")) {
            isError = true;
            request.setAttribute("LastNameError", "Only letters and spaces allowed");
        }

        // ✅ Validate Email
        if (email == null || email.isBlank()) {
            isError = true;
            request.setAttribute("EmailError", "Enter your Email");
        } else if (!email.matches("^[\\w.-]+@[\\w.-]+\\.[A-Za-z]{2,6}$")) {
            isError = true;
            request.setAttribute("EmailError", "Enter a valid Email address");
        }

        // ✅ Validate Password
        if (password == null || password.isBlank()) {
            isError = true;
            request.setAttribute("PasswordError", "Enter your Password");
        } else if (password.length() < 6) {
            isError = true;
            request.setAttribute("PasswordError", "Password must be at least 6 characters");
        }

        // ✅ Validate Confirm Password
        if (confirmPassword == null || confirmPassword.isBlank()) {
            isError = true;
            request.setAttribute("ConfirmPasswordError", "Confirm your Password");
        } else if (!password.equals(confirmPassword)) {
            isError = true;
            request.setAttribute("ConfirmPasswordError", "Passwords do not match");
        }

        // ✅ Validate Contact Number
        if (contactNum == null || contactNum.isBlank()) {
            isError = true;
            request.setAttribute("ContactNumError", "Enter your Contact Number");
        } else if (!contactNum.matches("\\d{10}")) {
            isError = true;
            request.setAttribute("ContactNumError", "Enter a valid 10-digit Contact Number");
        }

        // 🛠 Store values back for form refill
        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("gender", gender);
        request.setAttribute("email", email);
        request.setAttribute("password", password);
        request.setAttribute("confirmPassword", confirmPassword);
        request.setAttribute("contactNum", contactNum);
        request.setAttribute("role", role);

        // 🚦 If validation failed
        if (isError) {
            RequestDispatcher rd = request.getRequestDispatcher("LoginPage.jsp");
            rd.forward(request, response);
        } 
        // 💾 If passed, insert into DB
        else {
            try {
                Connection conn = Dbconnection.getConnection();

                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                String createdAt = now.format(formatter);

                PreparedStatement pstmt = conn.prepareStatement(
                    "INSERT INTO users (firstName, lastName, gender, email, password, contactNum, role, active, createdAt) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)"
                );
                pstmt.setString(1, firstName);
                pstmt.setString(2, lastName);
                pstmt.setString(3, gender);
                pstmt.setString(4, email);
                pstmt.setString(5, password);
                pstmt.setString(6, contactNum);
                pstmt.setString(7, role);
                pstmt.setBoolean(8, true); // active = true
                pstmt.setString(9, createdAt);

                pstmt.executeUpdate();
                System.out.println("✅ User record inserted successfully.");

            } catch (Exception e) {
                e.printStackTrace();
            }

            // 🎯 Success message
            request.setAttribute("message", "Welcome " + firstName + "! Please log in.");
            RequestDispatcher rd = request.getRequestDispatcher("LoginPage.jsp");
            rd.forward(request, response);
        }
    }
}
