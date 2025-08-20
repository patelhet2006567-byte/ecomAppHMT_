<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Product</title>

    <!-- Preload critical CSS -->
    <link rel="preload" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" as="style" onload="this.onload=null;this.rel='stylesheet'">
    <noscript><link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"></noscript>

    <!-- Load Font Awesome with media query to prevent render blocking -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" media="print" onload="this.media='all'">

    <!-- Performance-optimized CSS -->
    <style>
        :root {
            --purple: #8A2BE2;
            --gradient-btn: linear-gradient(45deg, #FF6B8B 0%, #FF8E53 100%);
            --card-bg: rgba(255,255,255,0.95);
        }
        
        body {
            font-family: system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
            min-height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%) fixed;
            color: #333;
            will-change: background;
        }
        
        .container {
            width: 94%;
            max-width: 700px;
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin: 1rem;
            will-change: transform;
        }
        
        h3 {
            color: var(--purple);
            text-align: center;
            margin-bottom: 1.5rem;
            font-size: 1.5rem;
            font-weight: 700;
        }
        
        h3::after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: var(--gradient-btn);
            border-radius: 2px;
            margin: 0.5rem auto 0;
        }
        
        .form-label {
            font-weight: 600;
            color: var(--purple);
            margin-bottom: 0.5rem;
            display: block;
        }
        
        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            background: #fff;
            transition: border-color 0.15s ease;
        }
        
        .form-control:focus {
            border-color: var(--purple);
            outline: 0;
            box-shadow: 0 0 0 0.2rem rgba(138, 43, 226, 0.1);
        }
        
        .input-group-text {
            background: var(--gradient-btn);
            color: white;
            border: none;
            padding: 0.75rem;
        }
        
        .btn-submit {
            width: 100%;
            padding: 0.75rem;
            background: var(--gradient-btn);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            margin-top: 1rem;
            will-change: transform;
            transition: transform 0.1s ease;
        }
        
        .btn-submit:active {
            transform: translateY(1px);
        }
        
        .rating-container {
            display: flex;
            justify-content: space-between;
            margin-top: 0.75rem;
        }
        
        .rating-btn {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.15s ease;
        }
        
        .rating-btn.active {
            background: var(--gradient-btn);
            color: white;
        }
        
        /* Optimize icon loading */
        .fa {
            display: inline-block;
            width: 1em;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="container">
    <h3><i class="fas fa-plus-circle"></i> Add New Product</h3>

    <form method="post" action="AddProductController">

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="productId" class="form-label"><i class="fas fa-barcode"></i> Product ID</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-hashtag"></i></span>
                    <input type="number" class="form-control" name="productId" id="productId" required>
                </div>
            </div>

            <div class="col-md-6 mb-3">
                <label for="productName" class="form-label"><i class="fas fa-tag"></i> Product Name</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-pen"></i></span>
                    <input type="text" class="form-control" name="productName" id="productName" required>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="category" class="form-label"><i class="fas fa-list"></i> Category</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-folder"></i></span>
                    <input type="text" class="form-control" name="category" id="category" required>
                </div>
            </div>

            <div class="col-md-6 mb-3">
                <label for="brand" class="form-label"><i class="fas fa-copyright"></i> Brand</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-building"></i></span>
                    <input type="text" class="form-control" name="brand" id="brand" required>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="qty" class="form-label"><i class="fas fa-boxes"></i> Quantity</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-layer-group"></i></span>
                    <input type="number" class="form-control" name="qty" id="qty" required>
                </div>
            </div>

            <div class="col-md-6 mb-3">
                <label for="price" class="form-label"><i class="fas fa-rupee-sign"></i> Price</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-money-bill-wave"></i></span>
                    <input type="number" step="0.01" class="form-control" name="price" id="price" required>
                </div>
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label"><i class="fas fa-star"></i> Rating</label>
            <div class="rating-container">
                <div class="rating-btn" data-value="1">1</div>
                <div class="rating-btn" data-value="2">2</div>
                <div class="rating-btn" data-value="3">3</div>
                <div class="rating-btn" data-value="4">4</div>
                <div class="rating-btn" data-value="5">5</div>
            </div>
            <input type="hidden" name="rating" id="rating" required>
        </div>

        <button type="submit" class="btn btn-submit">
            <i class="fas fa-paper-plane"></i> Submit Product
        </button>
    </form>
</div>

<!-- Defer non-critical JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" defer></script>

<!-- Efficient event delegation for rating buttons -->
<script>
    document.addEventListener('DOMContentLoaded', function() {
        document.querySelector('.rating-container').addEventListener('click', function(e) {
            if (e.target.classList.contains('rating-btn')) {
                document.querySelectorAll('.rating-btn').forEach(b => b.classList.remove('active'));
                e.target.classList.add('active');
                document.getElementById('rating').value = e.target.getAttribute('data-value');
            }
        });
    });
</script>

</body>
</html>