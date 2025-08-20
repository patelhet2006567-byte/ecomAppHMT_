<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Address List</title>
    <!-- Bootstrap 4.5 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .table-container {
            perspective: 1000px;
        }
        .table {
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            border-radius: 10px;
            overflow: hidden;
        }
        .table:hover {
            transform: translateY(-5px) scale(1.005);
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }
        .table thead th {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            color: white;
            border: none;
            font-weight: 600;
            letter-spacing: 0.5px;
        }
        .table tbody tr {
            transition: all 0.3s;
        }
        .table tbody tr:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            background-color: #f8f9fa;
        }
        .table td, .table th {
            vertical-align: middle;
            border-color: #e9ecef;
            padding: 12px 15px;
        }
        .btn-edit {
            background: linear-gradient(135deg, #00b09b 0%, #96c93d 100%);
            border: none;
            color: white;
            transition: all 0.3s;
        }
        .btn-delete {
            background: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
            border: none;
            color: white;
            transition: all 0.3s;
        }
        .btn-edit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,176,155,0.3);
            color: white;
        }
        .btn-delete:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,65,108,0.3);
            color: white;
        }
        .page-title {
            color: #343a40;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
            position: relative;
            display: inline-block;
        }
        .page-title:after {
            content: '';
            position: absolute;
            width: 50%;
            height: 4px;
            bottom: -10px;
            left: 0;
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            border-radius: 2px;
        }
        .alert-warning {
            background: linear-gradient(135deg, #ffd700 0%, #ffaa00 100%);
            color: #343a40;
            border: none;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(255,170,0,0.2);
        }
    </style>
</head>
<body class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-5">
        <h2 class="page-title">Address List</h2>
        <a href="AddressForm.jsp" class="btn btn-primary" style="background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%); border: none;">Add New Address</a>
    </div>

    <div class="table-container">
    <%
    ResultSet rs = (ResultSet) request.getAttribute("rs");

    if (rs != null) {
    %>
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Address Line</th>
                    <th>Landmark</th>
                    <th>City</th>
                    <th>State</th>
                    <th>Pincode</th>
                    <th>Label</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                while (rs.next()) {
                    Integer addressId = rs.getInt("addressId");
                    String addressLine = rs.getString("addressLine");
                    String landmark = rs.getString("landmark");
                    String city = rs.getString("city");
                    String state = rs.getString("state");
                    String pincode = rs.getString("pincode");
                    String label = rs.getString("label");
                %>
                    <tr>
                        <td><%= addressId %></td>
                        <td><%= addressLine %></td>
                        <td><%= landmark %></td>
                        <td><%= city %></td>
                        <td><%= state %></td>
                        <td><%= pincode %></td>
                        <td><%= label %></td>
                        <td>
                            <div class="d-flex">
                                <a href="AddressEditController?addressId=<%=addressId%>" class="btn btn-edit btn-sm mr-2">Edit</a>
                                <a href="AddressDeleteController?addressId=<%=addressId%>" class="btn btn-delete btn-sm">Delete</a>
                            </div>
                        </td>
                    </tr>
                <%
                }
                %>
            </tbody>
        </table>
    <%
    } else {
    %>
        <div class="alert alert-warning text-center py-3">No address data available.</div>
    <%
    }
    %>
    </div>

    <!-- Bootstrap 4.5 JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.min.js"></script>
</body>
</html>