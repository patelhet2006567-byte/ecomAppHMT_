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

@WebServlet("/SignupPageController")
public class SignupPageController extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Step 1: Receive data from form
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String contactNum = request.getParameter("contactNum");

        boolean isError = false;

        // Validate First Name
        if (firstName == null || firstName.isBlank()) {
            isError = true;
            request.setAttribute("FirstNameError", "Enter your First Name");
        } else if (!firstName.matches("[a-zA-Z]+")) {
            isError = true;
            request.setAttribute("FirstNameError", "First Name must contain only alphabets");
        }

        // Validate Last Name
        if (lastName == null || lastName.isBlank()) {
            isError = true;
            request.setAttribute("LastNameError", "Enter your Last Name");
        } else if (!lastName.matches("[a-zA-Z]+")) {
            isError = true;
            request.setAttribute("LastNameError", "Last Name must contain only alphabets");
        }

        // Validate Gender
        if (gender == null || gender.isBlank()) {
            isError = true;
            request.setAttribute("GenderError", "Please select your gender");
        }

        // Validate Email
        if (email == null || email.isBlank()) {
            isError = true;
            request.setAttribute("EmailError", "Enter your Email");
        } else if (!email.matches("^[\\w.-]+@[\\w.-]+\\.[A-Za-z]{2,6}$")) {
            isError = true;
            request.setAttribute("EmailError", "Enter a valid Email Address");
        }

        // Validate Contact Number
        if (contactNum == null || contactNum.isBlank()) {
            isError = true;
            request.setAttribute("ContactError", "Enter your Contact Number");
        } else if (!contactNum.matches("\\d{10}")) {
            isError = true;
            request.setAttribute("ContactError", "Contact Number must be 10 digits");
        }

        // Validate Password
        if (password == null || password.isBlank()) {
            isError = true;
            request.setAttribute("PasswordError", "Enter a Password");
        } else if (password.length() < 6) {
            isError = true;
            request.setAttribute("PasswordError", "Password must be at least 6 characters");
        }

        // Validate Confirm Password
        if (confirmPassword == null || confirmPassword.isBlank()) {
            isError = true;
            request.setAttribute("ConfirmPasswordError", "Please confirm your Password");
        } else if (!password.equals(confirmPassword)) {
            isError = true;
            request.setAttribute("ConfirmPasswordError", "Passwords do not match");
        }

        // Keep entered values so user doesn't retype
        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("gender", gender);
        request.setAttribute("email", email);
        request.setAttribute("contactNum", contactNum);

        if (isError) {
            // Send back to signup page with errors
            RequestDispatcher rd = request.getRequestDispatcher("SignupPage.jsp");
            rd.forward(request, response);
        } else {
            // Insert into DB
            try {
                Connection conn = Dbconnection.getConnection();
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                String createdAt = now.format(formatter);
                String query = "INSERT INTO users (firstName, lastName, gender, email, password, contactNum , role,createdAt , active ) VALUES (?, ?, ?, ?, ?, ?,?,?,?)";
                PreparedStatement pstmt = conn.prepareStatement(query);
                pstmt.setString(1, firstName);
                pstmt.setString(2, lastName);
                pstmt.setString(3, gender);
                pstmt.setString(4, email);
                pstmt.setString(5, password);
                pstmt.setString(6, contactNum);
                pstmt.setString(7, "user");
                pstmt.setString(8,createdAt);
                pstmt.setBoolean(9, true);
                pstmt.executeUpdate();

                // Success → redirect to login
                request.setAttribute("message", "Account created successfully! Please log in.");
                RequestDispatcher rd = request.getRequestDispatcher("LoginPage.jsp");
                rd.forward(request, response);

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("DbError", "Something went wrong. Please try again later.");
                RequestDispatcher rd = request.getRequestDispatcher("SignupPage.jsp");
                rd.forward(request, response);
            }
        }
    }
}