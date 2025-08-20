<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account - EcomPro</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        html {
            scroll-behavior: smooth;
        }
        
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
            overflow-x: hidden;
        }
        
        .signup-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.12);
            overflow: hidden;
            max-width: 580px;
            width: 100%;
            margin: auto;
        }
        
        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            padding: 50px 40px 35px;
            text-align: center;
            position: relative;
        }
        
        .brand-logo {
            width: 70px;
            height: 70px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 18px;
            margin: 0 auto 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }
        
        .brand-logo i {
            font-size: 2.2rem;
            color: white;
        }
        
        .card-header h1 {
            color: white;
            font-weight: 800;
            font-size: 2.2rem;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }
        
        .card-header p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 1rem;
            font-weight: 400;
            margin: 0;
        }
        
        .card-body {
            padding: 40px 40px 45px;
        }
        
        .form-section {
            margin-bottom: 28px;
        }
        
        .section-title {
            font-size: 1rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .section-title i {
            color: #667eea;
            font-size: 1.1rem;
        }
        
        .form-floating {
            margin-bottom: 16px;
            position: relative;
        }
        
        .form-floating .form-control {
            background: rgba(248, 250, 252, 0.8);
            border: 2px solid rgba(226, 232, 240, 0.8);
            border-radius: 14px;
            padding: 15px 18px;
            height: 58px;
            font-size: 0.95rem;
            font-weight: 500;
            color: #2d3748;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }
        
        .form-floating .form-control:focus {
            background: rgba(255, 255, 255, 0.95);
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }
        
        .form-floating label {
            color: #718096;
            font-weight: 600;
            font-size: 0.85rem;
            padding-left: 18px;
        }
        
        .form-select {
            background: rgba(248, 250, 252, 0.8);
            border: 2px solid rgba(226, 232, 240, 0.8);
            border-radius: 14px;
            padding: 16px 18px;
            height: 58px;
            font-size: 0.95rem;
            font-weight: 500;
            color: #2d3748;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            margin-bottom: 16px;
        }
        
        .form-select:focus {
            background: rgba(255, 255, 255, 0.95);
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }
        
        .form-select option {
            padding: 10px;
            background: white;
            color: #2d3748;
            font-weight: 500;
        }
        
        .password-field {
            position: relative;
            margin-bottom: 12px;
        }
        
        .password-input {
            background: rgba(248, 250, 252, 0.8);
            border: 2px solid rgba(226, 232, 240, 0.8);
            border-radius: 14px;
            padding: 18px 55px 18px 18px;
            height: 58px;
            font-size: 0.95rem;
            font-weight: 500;
            color: #2d3748;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            width: 100%;
        }
        
        .password-input:focus {
            background: rgba(255, 255, 255, 0.95);
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }
        
        .password-label {
            position: absolute;
            top: 50%;
            left: 18px;
            color: #718096;
            font-weight: 600;
            font-size: 0.85rem;
            transform: translateY(-50%);
            transition: all 0.3s ease;
            pointer-events: none;
            background: transparent;
            padding: 0 4px;
        }
        
        .password-input:focus + .password-label,
        .password-input:not(:placeholder-shown) + .password-label {
            top: 0;
            left: 14px;
            font-size: 0.75rem;
            color: #667eea;
            background: rgba(255, 255, 255, 0.9);
            padding: 0 6px;
        }
        
        .password-toggle {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #718096;
            font-size: 1rem;
            padding: 8px;
            border-radius: 6px;
            transition: all 0.2s ease;
        }
        
        .password-toggle:hover {
            color: #667eea;
            background: rgba(102, 126, 234, 0.1);
        }
        
        .btn-create-account {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            border: none;
            border-radius: 14px;
            padding: 18px;
            font-weight: 700;
            font-size: 1rem;
            width: 100%;
            color: white;
            margin-top: 25px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .btn-create-account:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(102, 126, 234, 0.3);
        }
        
        .login-link {
            text-align: center;
            padding-top: 25px;
            border-top: 1px solid rgba(226, 232, 240, 0.6);
            margin-top: 30px;
        }
        
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 700;
            font-size: 1rem;
            transition: all 0.2s ease;
        }
        
        .login-link a:hover {
            color: #764ba2;
            text-decoration: underline;
        }
        
        .form-check {
            margin-top: 20px;
        }
        
        .form-check-input {
            width: 18px;
            height: 18px;
            border-radius: 5px;
            border: 2px solid #e2e8f0;
            transition: all 0.2s ease;
        }
        
        .form-check-input:checked {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-color: #667eea;
        }
        
        .form-check-label {
            font-weight: 500;
            color: #718096;
            margin-left: 8px;
            font-size: 0.9rem;
        }
        
        .form-check-label a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        
        .form-check-label a:hover {
            text-decoration: underline;
        }
        
        /* Improved responsive design */
        @media (max-width: 768px) {
            body {
                padding: 20px 15px;
            }
            
            .card-header {
                padding: 35px 25px 25px;
            }
            
            .card-header h1 {
                font-size: 1.9rem;
            }
            
            .card-body {
                padding: 30px 25px 35px;
            }
            
            .form-section {
                margin-bottom: 22px;
            }
        }
        
        @media (max-width: 480px) {
            .card-header {
                padding: 25px 20px 20px;
            }
            
            .card-body {
                padding: 25px 20px 30px;
            }
            
            .brand-logo {
                width: 60px;
                height: 60px;
            }
            
            .brand-logo i {
                font-size: 1.9rem;
            }
            
            .card-header h1 {
                font-size: 1.7rem;
            }
            
            .password-input,
            .form-floating .form-control,
            .form-select {
                height: 54px;
                font-size: 0.9rem;
            }
        }
        
        /* Smooth scrolling fixes */
        
        * {
            -webkit-font-smoothing: antialiased;
            -moz-osx-font-smoothing: grayscale;
        }
    </style>
</head>
<body>
    <div class="signup-card">
        <div class="card-header">
            <div class="brand-logo">
                <i class="fas fa-shopping-bag"></i>
            </div>
            <h1>Create Account</h1>
            <p>Join thousands of satisfied customers worldwide</p>
        </div>
        
        <div class="card-body">
            <form action="SignupPageController" method="post">
                <div class="form-section">
                    <div class="section-title">
                        <i class="fas fa-user"></i>
                        Personal Information
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="firstName" name="firstName" placeholder="First Name">
                                <div class="text-danger">${FirstNameError}</div>
                                <label for="firstName">First Name</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="lastName" name="lastName" placeholder="Last Name">
                                <div class="text-danger">${LastNameError}</div>
                                <label for="lastName">Last Name</label>
                            </div>
                        </div>
                    </div>
                    
                    <select class="form-select" id="gender" name="gender">
                    	
                        <option value="">Choose your gender</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                        
                    </select>
                    <div class="text-danger">${GenderError}</div>
                </div>
                
                <div class="form-section">
                    <div class="section-title">
                        <i class="fas fa-envelope"></i>
                        Contact Details
                    </div>
                    <div class="form-floating">
                        <input type="email" class="form-control" id="email" name="email" placeholder="Email Address">
                        <label for="email">Email Address</label>
                        <div class="text-danger">${EmailError}</div>
                    </div>
                    
                    <div class="form-floating">
                        <input type="tel" class="form-control" id="contactNum" name="contactNum" placeholder="Contact Number" pattern="[0-9]{10}">
                        <label for="contactNum">Contact Number</label>
                        <div class="text-danger">${ContactError}</div>
                    </div>
                </div>
                
               
                <div class="form-section">
                    <div class="section-title">
                        <i class="fas fa-lock"></i>
                        Security
                    </div>
                    
                    <div class="password-field">
                        <input type="password" class="password-input" id="password" name="password" placeholder=" ">
                        <label class="password-label" for="password">Create Password</label>
                        <div class="text-danger">${PasswordError}</div>
                  		
                            

                    </div>
                    
                    <div class="password-field">
                        <input type="password" class="password-input" id="confirmPassword" name="confirmPassword" placeholder=" ">
                        <label class="password-label" for="confirmPassword">Confirm Password</label>
                        <div class="text-danger">${ConfirmPasswordError}</div>
                        
                   
                            
                        
                    </div>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" class="form-check-input" id="terms">
                    <label class="form-check-label" for="terms">
                        I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a>
                    </label>
                </div>
                
                <button type="submit" class="btn btn-primary btn-create-account">
                    <i class="fas fa-rocket me-2"></i>Create My Account
                </button>
            </form>
            
            <div class="login-link">
                Already have an account? <a href="LoginPage.jsp">Sign In Instead</a>
            </div>
        </div>
    </div>
</body>
</html>