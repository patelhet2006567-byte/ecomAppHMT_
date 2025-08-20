package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.Dbconnection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddProductController")
public class AddProductController extends HttpServlet {

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 	String productName = request.getParameter("productName");
	        String category = request.getParameter("category");
	        int qty = Integer.parseInt(request.getParameter("qty"));
	        String brand = request.getParameter("brand");
	        double price = Double.parseDouble(request.getParameter("price"));
	        int rating = Integer.parseInt(request.getParameter("rating"));
	        
	        try {
	        	
	        	Connection conn = Dbconnection.getConnection();
	            
	            PreparedStatement pstmt = conn.prepareStatement("INSERT INTO products (productName, category, qty , brand , price , rating) VALUES (?, ?, ?, ?, ?, ?)");
	            
	            pstmt.setString(1, productName);
	            pstmt.setString(2, category);
	            pstmt.setInt(3, qty);
	            pstmt.setString(4, brand);
	            pstmt.setDouble(5, price);
	            pstmt.setInt(6, rating);
	            
	            
	            pstmt.executeUpdate();
	          
	            
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        response.sendRedirect("ListproductsController");
	}
}
