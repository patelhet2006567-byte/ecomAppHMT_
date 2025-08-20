<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    
    <!-- Bootstrap 4.5 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.0/font/bootstrap-icons.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #6c5ce7;
            --accent: #00cec9;
            --danger: #ff7675;
            --warning: #fdcb6e;
            --success: #55efc4;
            --dark: #2d3436;
            --light: #f1f2f6;
            --purple: #a55eea;
            --pink: #fd79a8;
            --blue: #0984e3;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #0f0f1a, #1a1a2e);
            color: var(--light);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            perspective: 1000px;
            overflow-x: hidden;
        }

        .dashboard-container {
            max-width: 800px;
            width: 100%;
            padding: 2rem;
            position: relative;
        }

        .menu-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 2rem;
            text-align: center;
            color: white;
            position: relative;
            display: inline-block;
            left: 50%;
            transform: translateX(-50%);
        }

        .menu-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(to right, var(--primary), var(--accent));
            border-radius: 2px;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
        }

        .menu-card {
            background: rgba(30, 30, 45, 0.8);
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transform-style: preserve-3d;
        }

        .menu-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, 
                transparent, 
                rgba(108, 92, 231, 0.1), 
                rgba(0, 206, 201, 0.1), 
                transparent);
            z-index: -1;
            opacity: 0;
            transition: opacity 0.5s ease;
        }

        .menu-card:hover {
            transform: translateY(-10px) rotateX(5deg) rotateY(5deg);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.4);
        }

        .menu-card:hover::before {
            opacity: 1;
        }

        .menu-card i {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            transition: all 0.3s ease;
        }

        .menu-card:hover i {
            transform: scale(1.2);
        }

        .menu-card a {
            color: var(--light);
            text-decoration: none;
            font-weight: 500;
            font-size: 1.1rem;
            transition: all 0.3s ease;
            display: block;
            position: relative;
            z-index: 2;
        }

        .menu-card:hover a {
            color: white;
        }

        .menu-card a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--accent);
            transition: width 0.3s ease;
        }

        .menu-card:hover a::after {
            width: 100%;
        }

        .floating-elements {
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            overflow: hidden;
            z-index: -1;
        }

        .floating-element {
            position: absolute;
            border-radius: 50%;
            filter: blur(60px);
            opacity: 0.15;
            animation: float 20s infinite linear;
        }

        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            25% { transform: translate(50px, 50px) rotate(90deg); }
            50% { transform: translate(0, 100px) rotate(180deg); }
            75% { transform: translate(-50px, 50px) rotate(270deg); }
            100% { transform: translate(0, 0) rotate(360deg); }
        }

        /* Different colors for different cards */
        .menu-card:nth-child(1) { border-top: 3px solid var(--primary); }
        .menu-card:nth-child(2) { border-top: 3px solid var(--accent); }
        .menu-card:nth-child(3) { border-top: 3px solid var(--pink); }
        .menu-card:nth-child(4) { border-top: 3px solid var(--warning); }
        .menu-card:nth-child(5) { border-top: 3px solid var(--success); }
        .menu-card:nth-child(6) { border-top: 3px solid var(--blue); }

        .menu-card:nth-child(1):hover { background: rgba(108, 92, 231, 0.2); }
        .menu-card:nth-child(2):hover { background: rgba(0, 206, 201, 0.2); }
        .menu-card:nth-child(3):hover { background: rgba(253, 121, 168, 0.2); }
        .menu-card:nth-child(4):hover { background: rgba(253, 203, 110, 0.2); }
        .menu-card:nth-child(5):hover { background: rgba(85, 239, 196, 0.2); }
        .menu-card:nth-child(6):hover { background: rgba(9, 132, 227, 0.2); }

        @media (max-width: 768px) {
            .menu-grid {
                grid-template-columns: 1fr;
            }
            
            .menu-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <!-- Floating background elements -->
    <div class="floating-elements">
        <div class="floating-element" style="width: 300px; height: 300px; background: var(--primary); top: 10%; left: 10%; animation-delay: 0s;"></div>
        <div class="floating-element" style="width: 400px; height: 400px; background: var(--accent); bottom: 10%; right: 10%; animation-delay: 5s;"></div>
        <div class="floating-element" style="width: 200px; height: 200px; background: var(--pink); top: 50%; left: 30%; animation-delay: 10s;"></div>
    </div>

    <div class="dashboard-container">
        <h1 class="menu-title">Admin Dashboard</h1>
        
        <div class="menu-grid">
            <div class="menu-card">
                <i class="bi bi-person-plus"></i>
                <a href="AddNewUser.jsp">Add New User</a>
            </div>
            
            <div class="menu-card">
                <i class="bi bi-box-seam"></i>
                <a href="ProductPage.jsp">Add Product</a>
            </div>
            
            <div class="menu-card">
                <i class="bi bi-list-ul"></i>
                <a href="ListproductsController">Product List</a>
            </div>
            
            <div class="menu-card">
                <i class="bi bi-people"></i>
                <a href="UserListController">User List</a>
            </div>
            
            <div class="menu-card">
                <i class="bi bi-person-check"></i>
                <a href="AdminListController">Admin List</a>
            </div>
            
            <div class="menu-card">
                <i class="bi bi-person-lines-fill"></i>
                <a href="CustomerList.jsp">Customer List</a>
            </div>
        </div>
    </div>

    <!-- Bootstrap 4.5 JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.min.js"></script>
    
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // 3D tilt effect for cards
            const cards = document.querySelectorAll('.menu-card');
            
            cards.forEach(card => {
                card.addEventListener('mousemove', (e) => {
                    const xAxis = (card.offsetWidth / 2 - e.offsetX) / 15;
                    const yAxis = (card.offsetHeight / 2 - e.offsetY) / 15;
                    card.style.transform = `translateY(-10px) rotateY(${xAxis}deg) rotateX(${yAxis}deg)`;
                });
                
                card.addEventListener('mouseleave', () => {
                    card.style.transform = 'translateY(-10px) rotateX(5deg) rotateY(5deg)';
                });
            });
            
            // Floating elements animation
            const floatingElements = document.querySelectorAll('.floating-element');
            floatingElements.forEach(el => {
                // Randomize animation duration
                const duration = Math.random() * 30 + 20;
                el.style.animationDuration = `${duration}s`;
            });
        });
    </script>
</body>
</html>