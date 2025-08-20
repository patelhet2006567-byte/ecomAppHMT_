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
import jakarta.servlet.http.HttpSession;



@WebServlet("/AddtoCartController")
public class AddtoCartController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		Integer productId = Integer.parseInt(request.getParameter("productId"));
		HttpSession session = request.getSession();
		Integer userId = (Integer) session.getAttribute("userId");
		
		
		try {
			
			Connection conn = Dbconnection.getConnection();
			
			PreparedStatement ps = conn.prepareStatement("INSERT INTO cart (userId, productId) VALUES(?, ?)");
			ps.setInt(1, userId);
			ps.setInt(2, productId);
			
			ps.executeUpdate();
			
			System.out.println("Added to cart.....");
			response.sendRedirect("ListproductsController");
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		
	}
	
}