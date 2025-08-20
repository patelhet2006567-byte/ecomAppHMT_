<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up | Premium</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #6c5ce7;
            --secondary: #a29bfe;
            --accent: #00cec9;
            --danger: #ff7675;
            --success: #55efc4;
            --warning: #fdcb6e;
            --dark: #2d3436;
            --light: #f5f6fa;
            --card-bg: #ffffff;
            --text-dark: #2d3436;
            --text-light: #f5f6fa;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            color: var(--text-dark);
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 20px;
        }

        .form-container {
            background-color: var(--card-bg);
            width: 100%;
            max-width: 900px;
            border-radius: 20px;
            box-shadow: 
                0 10px 30px rgba(0, 0, 0, 0.2),
                0 0 0 2px rgba(255, 255, 255, 0.1);
            overflow: hidden;
            transform-style: preserve-3d;
            perspective: 1000px;
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .form-container:hover {
            transform: translateY(-5px) rotateX(5deg);
            box-shadow: 
                0 15px 35px rgba(0, 0, 0, 0.3),
                0 5px 15px rgba(0, 0, 0, 0.1),
                0 0 0 3px rgba(255, 255, 255, 0.2);
        }

        .form-header {
            background: linear-gradient(135deg, var(--primary), var(--accent));
            color: white;
            padding: 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .form-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 70%);
            transform: rotate(30deg);
            animation: shine 6s infinite;
        }

        @keyframes shine {
            0% { transform: rotate(30deg) translate(-30%, -30%); }
            100% { transform: rotate(30deg) translate(30%, 30%); }
        }

        .form-header h2 {
            font-weight: 700;
            margin: 0;
            position: relative;
            z-index: 1;
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        .form-body {
            padding: 2.5rem;
        }

        .form-control, .form-select {
            background-color: rgba(245, 246, 250, 0.8);
            border: 2px solid rgba(108, 92, 231, 0.2);
            border-radius: 10px;
            padding: 12px 15px;
            transition: all 0.3s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(108, 92, 231, 0.2);
            background-color: white;
            transform: translateY(-2px);
        }

        .form-label {
            font-weight: 500;
            color: var(--dark);
            margin-bottom: 8px;
            display: block;
        }

        .input-group-text {
            background: linear-gradient(135deg, var(--secondary), var(--primary));
            color: white;
            border: none;
            font-weight: 500;
        }

        .btn-submit {
            background: linear-gradient(135deg, var(--primary), var(--accent));
            color: white;
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(108, 92, 231, 0.3);
            position: relative;
            overflow: hidden;
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(108, 92, 231, 0.4);
        }

        .btn-submit::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: 0.5s;
        }

        .btn-submit:hover::before {
            left: 100%;
        }

        .form-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            border: 1px solid rgba(0,0,0,0.05);
        }

        .form-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            border-color: rgba(108, 92, 231, 0.3);
        }

        .form-card-title {
            color: var(--primary);
            font-weight: 600;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }

        .form-card-title i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        .floating-label {
            position: relative;
            margin-bottom: 20px;
        }

        .floating-label .form-control {
            padding-top: 24px;
        }

        .floating-label label {
            position: absolute;
            top: 12px;
            left: 15px;
            color: #666;
            transition: all 0.3s ease;
            pointer-events: none;
            font-size: 14px;
        }

        .floating-label .form-control:focus + label,
        .floating-label .form-control:not(:placeholder-shown) + label {
            top: 5px;
            font-size: 11px;
            color: var(--primary);
            background: white;
            padding: 0 5px;
            border-radius: 4px;
        }

        .password-toggle {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #666;
            cursor: pointer;
        }

        .password-toggle:hover {
            color: var(--primary);
        }

        .divider {
            display: flex;
            align-items: center;
            margin: 20px 0;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid rgba(0,0,0,0.1);
        }

        .divider-text {
            padding: 0 10px;
            color: #666;
            font-size: 14px;
        }

        @media (max-width: 768px) {
            .form-body {
                padding: 1.5rem;
            }
            
            .form-container {
                margin: 20px;
            }
        }
    </style>
</head>
<body>
<div class="form-container">
    <div class="form-header">
        <h2><i class="bi bi-person-gear"></i> Update User Profile</h2>
    </div>
    
    <div class="form-body">
        <form action="UpdateRoleController" method="post">
            <!-- User ID (Hidden) -->
            <input type="hidden" name="userId" value="${userId}"/>
            
            <div class="form-card">
                <div class="form-card-title">
                    <i class="bi bi-person-badge"></i> Basic Information
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <div class="floating-label">
                            <input type="text" name="firstName" class="form-control" value="${firstName}" placeholder=" " required>
                            <label>First Name</label>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="floating-label">
                            <input type="text" name="lastName" class="form-control" value="${lastName}" placeholder=" " required>
                            <label>Last Name</label>
                        </div>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <div class="floating-label">
                            <input type="email" name="email" class="form-control" value="${email}" placeholder=" " required>
                            <label>Email Address</label>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="floating-label">
                            <div class="input-group">
                                <span class="input-group-text">+91</span>
                                <input type="tel" class="form-control" name="contactNum" value="${contactNum}" placeholder=" " required>
                                <label style="left: 55px;">Phone Number</label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="form-card">
                <div class="form-card-title">
                    <i class="bi bi-shield-lock"></i> Account Settings
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Gender</label>
                        <select name="gender" class="form-select">
                            <option disabled selected value="">Select Gender</option>
                            <option value="Male" <c:if test="${gender == 'Male'}">selected</c:if>>Male</option>
                            <option value="Female" <c:if test="${gender == 'Female'}">selected</c:if>>Female</option>
                            <option value="Other" <c:if test="${gender == 'Other'}">selected</c:if>>Other</option>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Role</label>
                        <select name="role" class="form-select">
                            <option disabled selected value="">Select Role</option>
                            <option value="admin" <c:if test="${role == 'admin'}">selected</c:if>>Admin</option>
                            <option value="customer" <c:if test="${role == 'customer'}">selected</c:if>>Customer</option>
                        </select>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <div class="floating-label">
                            <input type="password" name="password" class="form-control" placeholder=" " value="${password}">
                            <label>Password</label>
                            <button type="button" class="password-toggle">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Account Status</label>
                        <select name="active" class="form-select">
                            <option value="1" <c:if test="${active == 1}">selected</c:if>>Active</option>
                            <option value="0" <c:if test="${active == 0}">selected</c:if>>Inactive</option>
                        </select>
                    </div>
                </div>
            </div>
            
            <div class="form-card">
                <div class="form-card-title">
                    <i class="bi bi-calendar-check"></i> System Information
                </div>
                
                <div class="mb-3">
                    <div class="floating-label">
                        <input type="text" class="form-control" name="createdAt" value="${createdAt}" placeholder=" " readonly>
                        <label>Created At</label>
                    </div>
                </div>
            </div>
            
            <button type="submit" class="btn btn-submit w-100 mt-3">
                <i class="bi bi-save-fill me-2"></i> Update Profile
            </button>
        </form>
    </div>
</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        // Password toggle functionality
        document.querySelectorAll('.password-toggle').forEach(function(toggle) {
            toggle.addEventListener('click', function() {
                const input = this.parentElement.querySelector('input');
                const icon = this.querySelector('i');
                
                if (input.type === 'password') {
                    input.type = 'text';
                    icon.classList.remove('bi-eye');
                    icon.classList.add('bi-eye-slash');
                } else {
                    input.type = 'password';
                    icon.classList.remove('bi-eye-slash');
                    icon.classList.add('bi-eye');
                }
            });
        });
        
        // Add floating label functionality for all floating-label inputs
        document.querySelectorAll('.floating-label input, .floating-label select').forEach(function(input) {
            // Check if the input has a value on load
            if (input.value) {
                input.nextElementSibling.style.top = '5px';
                input.nextElementSibling.style.fontSize = '11px';
                input.nextElementSibling.style.color = '#6c5ce7';
                input.nextElementSibling.style.background = 'white';
                input.nextElementSibling.style.padding = '0 5px';
                input.nextElementSibling.style.borderRadius = '4px';
            }
            
            input.addEventListener('focus', function() {
                this.nextElementSibling.style.top = '5px';
                this.nextElementSibling.style.fontSize = '11px';
                this.nextElementSibling.style.color = '#6c5ce7';
                this.nextElementSibling.style.background = 'white';
                this.nextElementSibling.style.padding = '0 5px';
                this.nextElementSibling.style.borderRadius = '4px';
            });
            
            input.addEventListener('blur', function() {
                if (!this.value) {
                    this.nextElementSibling.style.top = '12px';
                    this.nextElementSibling.style.fontSize = '14px';
                    this.nextElementSibling.style.color = '#666';
                    this.nextElementSibling.style.background = 'transparent';
                    this.nextElementSibling.style.padding = '0';
                }
            });
        });
    });
</script>
</body>
</html>