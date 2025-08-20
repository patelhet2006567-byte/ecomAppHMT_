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



@WebServlet("/AddressUpdateController")
public class AddressUpdateController extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		try {
			
			Integer addressId = Integer.parseInt(request.getParameter("addressId"));
			String addressLine = request.getParameter("addressLine");
			String landmark = request.getParameter("landmark");
			String city = request.getParameter("city");
			String state = request.getParameter("state");
			String pincode = request.getParameter("pincode");
			String label = request.getParameter("label");
			
			
			Connection conn = Dbconnection.getConnection();
			
			PreparedStatement ps = conn.prepareStatement("UPDATE address SET addressLine = ?, landmark = ?, city = ?, state = ?, pincode = ?, label = ? where addressId = ?");
			ps.setString(1, addressLine);
			ps.setString(2, landmark);
			ps.setString(3, city);
			ps.setString(4, state);
			ps.setString(5, pincode);
			ps.setString(6, label);
			ps.setInt(7, addressId);
			
			int record = ps.executeUpdate();
			
			if(record > 0) {
				response.sendRedirect("AddressDataController");
			}else {
				response.getWriter().println();
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
	
}
