package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.Dbconnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



@WebServlet("/UpdateProductController")
public class UpdateProductController extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		try {
			
			Integer productId = Integer.parseInt(request.getParameter("productId"));
			String productName = request.getParameter("productName");
			String brand = request.getParameter("brand");
			String category = request.getParameter("category");
			String rating = request.getParameter("rating");
			Integer qty = Integer.parseInt(request.getParameter("qty"));
			Integer price = Integer.parseInt(request.getParameter("price"));
			
			
			Connection conn = Dbconnection.getConnection();
			PreparedStatement pstmt = conn.prepareStatement(
					"UPDATE products SET productName = ?, brand = ?, category = ?, rating = ?, qty = ?, price = ? WHERE productId = ?");
			
			pstmt.setString(1, productName);
			pstmt.setString(2, brand);
			pstmt.setString(3, category);
			pstmt.setString(4, rating);
			pstmt.setInt(5, qty);
			pstmt.setInt(6, price);
			pstmt.setInt(7, productId);
			
			int rows = pstmt.executeUpdate();
			
			if(rows > 0) {
				response.sendRedirect("ListproductsController");
			}else {
				response.getWriter().println();
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
	
}
