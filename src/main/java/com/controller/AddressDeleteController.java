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



@WebServlet("/AddressDeleteController")
public class AddressDeleteController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		Integer addressId = Integer.parseInt(request.getParameter("addressId"));
		
		try {
			
			Connection conn = Dbconnection.getConnection();
			
			PreparedStatement pstmt = conn.prepareStatement("DELETE from address where addressId = ?");
			pstmt.setInt(1, addressId);
			
			
			int recorde = pstmt.executeUpdate();
			
			if (recorde == 0) {
				System.out.println("Somthing went wrong");
			}else {
				System.out.println(recorde + " Address deleted Successfully....");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}