<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Address Book Portal</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<style>
    body {
        background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        justify-content: center;
        padding: 20px;
    }
    
    .portal-container {
        max-width: 600px;
        margin: 0 auto;
        text-align: center;
    }
    
    .portal-title {
        color: #3a4a6d;
        margin-bottom: 30px;
        font-weight: 700;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
    }
    
    .portal-btn {
        display: block;
        width: 100%;
        padding: 15px;
        margin: 15px 0;
        border: none;
        border-radius: 10px;
        font-size: 18px;
        font-weight: 600;
        color: white;
        text-decoration: none;
        transition: all 0.3s ease;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        position: relative;
        overflow: hidden;
    }
    
    .portal-btn:before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: 0.5s;
    }
    
    .portal-btn:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 20px rgba(0,0,0,0.2);
    }
    
    .portal-btn:hover:before {
        left: 100%;
    }
    
    .btn-new {
        background: linear-gradient(45deg, #6a11cb 0%, #2575fc 100%);
    }
    
    .btn-view {
        background: linear-gradient(45deg, #11998e 0%, #38ef7d 100%);
    }
    
    .btn-icon {
        margin-right: 10px;
    }
</style>
</head>
<body>
<div class="portal-container">
    <h1 class="portal-title mb-4">
        <i class="fas fa-address-book me-2"></i>Address Book Portal
    </h1>
    
    <a href="AddressForm.jsp" class="portal-btn btn-new">
        <i class="fas fa-plus-circle btn-icon"></i>New Address
    </a>
    
    <a href="AddressDataController" class="portal-btn btn-view">
        <i class="fas fa-list btn-icon"></i>View Addresses
    </a>
    
    <a href="ListproductsController" class="portal-btn btn-new">
        <i class="fas fa-plus-circle btn-icon"></i>Product List
    </a>
    
    <a href="AddtocartList" class="portal-btn btn-view">
        <i class="fas fa-list btn-icon"></i> Cart List 
    </a>
</div>

<!-- Bootstrap JS Bundle with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>