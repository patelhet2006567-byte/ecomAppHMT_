<%@page import="com.util.Dbconnection"%>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Dashboard</title>
    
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
            perspective: 1000px;
            overflow-x: hidden;
        }

        .dashboard-container {
            padding: 2rem;
            position: relative;
            z-index: 10;
        }

        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 2rem;
            color: white;
            position: relative;
            display: inline-block;
            text-shadow: 0 2px 10px rgba(0,0,0,0.3);
        }

        .page-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(to right, var(--accent), var(--primary));
            border-radius: 2px;
            box-shadow: 0 2px 10px rgba(108, 92, 231, 0.5);
        }

        .table-wrapper {
            background: rgba(30, 30, 45, 0.8);
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transform-style: preserve-3d;
            transition: all 0.5s ease;
            position: relative;
            overflow: hidden;
        }

        .table-wrapper::before {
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

        .table-wrapper:hover {
            transform: translateY(-5px) rotateX(2deg) rotateY(2deg);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.4);
        }

        .table-wrapper:hover::before {
            opacity: 0.8;
        }

        .table {
            color: var(--light);
            margin-bottom: 0;
        }

        .table thead th {
            border-bottom: 2px solid rgba(255,255,255,0.1);
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            background: rgba(45, 45, 60, 0.8);
            position: sticky;
            top: 0;
        }

        .table-striped tbody tr:nth-of-type(odd) {
            background-color: rgba(255,255,255,0.03);
        }

        .table-hover tbody tr {
            transition: all 0.3s ease;
            transform-origin: left center;
        }

        .table-hover tbody tr:hover {
            background: rgba(108, 92, 231, 0.1) !important;
            transform: scale(1.02) translateX(10px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .table-bordered td, .table-bordered th {
            border: 1px solid rgba(255,255,255,0.1);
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
            opacity: 0.1;
            animation: float 20s infinite linear;
        }

        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            25% { transform: translate(50px, 50px) rotate(90deg); }
            50% { transform: translate(0, 100px) rotate(180deg); }
            75% { transform: translate(-50px, 50px) rotate(270deg); }
            100% { transform: translate(0, 0) rotate(360deg); }
        }

        .status-badge {
            display: inline-block;
            padding: 0.25rem 0.5rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .status-active {
            background: rgba(85, 239, 196, 0.2);
            color: var(--success);
            box-shadow: 0 0 10px rgba(85, 239, 196, 0.2);
        }

        .status-inactive {
            background: rgba(255, 118, 117, 0.2);
            color: var(--danger);
            box-shadow: 0 0 10px rgba(255, 118, 117, 0.2);
        }

        .password-cell {
            font-family: monospace;
            letter-spacing: 2px;
            color: var(--warning);
        }

        .gender-male {
            color: var(--blue);
        }

        .gender-female {
            color: var(--pink);
        }

        .gender-other {
            color: var(--purple);
        }

        .refresh-btn {
            position: absolute;
            right: 2rem;
            top: 2rem;
            background: linear-gradient(to right, var(--primary), var(--accent));
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            box-shadow: 0 5px 15px rgba(108, 92, 231, 0.4);
            transition: all 0.3s ease;
        }

        .refresh-btn:hover {
            transform: rotate(180deg) scale(1.1);
        }

        @media (max-width: 768px) {
            .dashboard-container {
                padding: 1rem;
            }
            
            .page-title {
                font-size: 2rem;
            }
            
            .table-wrapper {
                padding: 1rem;
                overflow-x: auto;
            }
            
            .refresh-btn {
                position: relative;
                right: auto;
                top: auto;
                margin-bottom: 1rem;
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
        <h1 class="page-title">Customer List</h1>
        <button class="refresh-btn" title="Refresh Data">
            <i class="bi bi-arrow-clockwise"></i>
        </button>
        
        <div class="table-wrapper">
            <table class="table table-bordered table-striped table-hover">
                <thead class="thead-dark">
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Gender</th>
                        <th>Email</th>
                        <th>Password</th>
                        <th>Contact</th>
                        <th>Created</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    ResultSet rs = null;
                    try {
                        Connection conn = Dbconnection.getConnection();
                        PreparedStatement pstmt = conn.prepareStatement("select * from users where role = ?");
                        pstmt.setString(1, "USER");
                        rs = pstmt.executeQuery();

                        while (rs.next()) {
                            Integer userId = rs.getInt("userId");
                            String firstName = rs.getString("firstName");
                            String lastName = rs.getString("lastName");
                            String gender = rs.getString("gender");
                            String email = rs.getString("email");
                            String password = rs.getString("password");
                            String contactNumber = rs.getString("contactNum");
                            String createdAt = rs.getString("createdAt");
                            String active = rs.getString("active");
                %>
                    <tr>
                        <td><%= userId %></td>
                        <td><%= firstName %></td>
                        <td><%= lastName %></td>
                        <td class="gender-<%= gender.toLowerCase() %>"><%= gender %></td>
                        <td><%= email %></td>
                        <td class="password-cell"><%= password.replaceAll(".", "•") %></td>
                        <td><%= contactNumber %></td>
                        <td><%= createdAt %></td>
                        <td>
                            <span class="status-badge status-<%= active.equalsIgnoreCase("true") ? "active" : "inactive" %>">
                                <%= active.equalsIgnoreCase("true") ? "Active" : "Inactive" %>
                                <i class="bi bi-<%= active.equalsIgnoreCase("true") ? "check-circle" : "x-circle" %> ml-1"></i>
                            </span>
                        </td>
                    </tr>
                <%
                        }
                        rs.close();
                        pstmt.close();
                        conn.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Bootstrap 4.5 JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.min.js"></script>
    
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // 3D tilt effect for table wrapper
            const tableWrapper = document.querySelector('.table-wrapper');
            
            tableWrapper.addEventListener('mousemove', (e) => {
                const xAxis = (tableWrapper.offsetWidth / 2 - e.offsetX) / 20;
                const yAxis = (tableWrapper.offsetHeight / 2 - e.offsetY) / 20;
                tableWrapper.style.transform = `translateY(-5px) rotateY(${xAxis}deg) rotateX(${yAxis}deg)`;
            });
            
            tableWrapper.addEventListener('mouseleave', () => {
                tableWrapper.style.transform = 'translateY(-5px) rotateX(2deg) rotateY(2deg)';
            });

            // Refresh button functionality
            document.querySelector('.refresh-btn').addEventListener('click', function() {
                this.classList.add('rotating');
                setTimeout(() => {
                    window.location.reload();
                }, 500);
            });

            // Floating elements animation
            const floatingElements = document.querySelectorAll('.floating-element');
            floatingElements.forEach(el => {
                // Randomize animation duration
                const duration = Math.random() * 30 + 20;
                el.style.animationDuration = `${duration}s`;
            });

            // Password toggle functionality (for admins)
            document.querySelectorAll('.password-cell').forEach(cell => {
                cell.addEventListener('click', function() {
                    const original = this.getAttribute('data-original');
                    if (original) {
                        this.textContent = original.replaceAll(".", "•");
                        this.removeAttribute('data-original');
                    } else {
                        // In a real application, you would fetch the original password securely
                        // This is just for demonstration
                        this.setAttribute('data-original', this.textContent);
                        this.textContent = "••••••••";
                    }
                });
            });
        });
    </script>
</body>
</html>