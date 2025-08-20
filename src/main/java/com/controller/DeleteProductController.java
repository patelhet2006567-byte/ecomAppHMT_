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

@WebServlet("/DeleteProductController")
public class DeleteProductController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
		
		String productIdStr = request.getParameter("productId");
        int productId = Integer.parseInt(productIdStr);
        
        try { 
            Connection conn = Dbconnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("DELETE FROM products WHERE productId = ?");
            pstmt.setInt(1, productId);

            int rowsDeleted = pstmt.executeUpdate();

            if (rowsDeleted > 0) {
                request.setAttribute("message", "✅ Product deleted successfully.");
            } else {
                request.setAttribute("message", "⚠ No product found with the given ID.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "❌ Error occurred: " + e.getMessage());
        }


        response.sendRedirect("ListproductsController");
	}
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String productIdStr = request.getParameter("productId");
        int productId = Integer.parseInt(productIdStr);
        
        try { 
            Connection conn = Dbconnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("DELETE FROM products WHERE productId = ?");
            pstmt.setInt(1, productId);

            int rowsDeleted = pstmt.executeUpdate();

            if (rowsDeleted > 0) {
                request.setAttribute("message", "✅ Product deleted successfully.");
            } else {
                request.setAttribute("message", "⚠ No product found with the given ID.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "❌ Error occurred: " + e.getMessage());
        }


        response.sendRedirect("ListproductsController");
    }
}
