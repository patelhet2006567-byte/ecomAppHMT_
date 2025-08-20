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

@WebServlet("/ListproductsController")
public class ListproductsController extends HttpServlet {

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Connection conn = Dbconnection.getConnection();

		    PreparedStatement pstmt = conn.prepareStatement("select * from products");

		    ResultSet rs = pstmt.executeQuery();
		    
		    request.setAttribute("rs", rs);  

		
		 RequestDispatcher rd = request.getRequestDispatcher("ListProduct.jsp");
		 rd.forward(request, response);

		   

		} catch (Exception e) {
		    e.printStackTrace();
		}
	}
}
