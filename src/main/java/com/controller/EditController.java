package com.controller;

import java.io.IOException;
import java.net.http.HttpClient;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.Dbconnection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditController")
public class EditController extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
	Integer productId = Integer.parseInt(request.getParameter("productId"));
	
	try {
		
		Connection conn = Dbconnection.getConnection();
		
		PreparedStatement pstmt = conn.prepareStatement("select * from products where productId = ?");
		pstmt.setInt(1,productId);
		
		ResultSet rs = pstmt.executeQuery();
		
		rs.next();
		
		String productName = rs.getString("productName");
		String category = rs.getString("category"); 
		Integer price  = rs.getInt("price");
		Integer qty = rs.getInt("qty");
		String brand = rs.getString("brand");
		Integer rating = rs.getInt("rating");
		
		request.setAttribute("productId",productId);
		request.setAttribute("productName", productName);
		request.setAttribute("category", category);
		request.setAttribute("price", price);
		request.setAttribute("qty", qty);
		request.setAttribute("brand", brand);
		request.setAttribute("rating", rating);
		
		RequestDispatcher rd = request.getRequestDispatcher("ProductUpdate.jsp");
		rd.forward(request, response);
	}catch(Exception e) {
		e.printStackTrace();
	}
}
}
