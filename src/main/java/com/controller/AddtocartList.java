package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.Dbconnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/AddtocartList")
public class AddtocartList extends HttpServlet{

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		//Integer productId = Integer.parseInt(request.getParameter("productId"));
		HttpSession session = request.getSession();
		Integer userId = (Integer) session.getAttribute("userId");
		
		try {
			
			Connection conn = Dbconnection.getConnection();
			
			PreparedStatement ps = conn.prepareStatement("SELECT c.cartId, p.productName, p.price , p.productId " +
				    "FROM cart c " + "JOIN products p ON c.productId = p.productId " +
				    "WHERE c.userId = ?");
			ps.setInt(1, userId);
			//ps.setInt(2, productId);
			
			ResultSet rs = ps.executeQuery();
			
			request.setAttribute("rs", rs);
			
			request.getRequestDispatcher("AddtocartList.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
	
}
