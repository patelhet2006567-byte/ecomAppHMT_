<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - EcomPro</title>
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
        
        .login-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.12);
            overflow: hidden;
            max-width: 480px;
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
        
        .password-field {
            position: relative;
            margin-bottom: 16px;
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
        
        .forgot-password {
            text-align: right;
            margin-bottom: 20px;
        }
        
        .forgot-password a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.2s ease;
        }
        
        .forgot-password a:hover {
            color: #764ba2;
            text-decoration: underline;
        }
        
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            border: none;
            border-radius: 14px;
            padding: 18px;
            font-weight: 700;
            font-size: 1rem;
            width: 100%;
            color: white;
            margin-top: 10px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(102, 126, 234, 0.3);
        }
        

        
        .signup-link {
            text-align: center;
            padding-top: 25px;
            border-top: 1px solid rgba(226, 232, 240, 0.6);
            margin-top: 10px;
        }
        
        .signup-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 700;
            font-size: 1rem;
            transition: all 0.2s ease;
        }
        
        .signup-link a:hover {
            color: #764ba2;
            text-decoration: underline;
        }
        
        .form-check {
            margin-top: 15px;
            margin-bottom: 10px;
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
        
        /* Responsive design */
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
            .form-floating .form-control {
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
    <div class="login-card">
        <div class="card-header">
            <div class="brand-logo">
                <i class="fas fa-shopping-bag"></i>
            </div>
            <h1>Welcome Back</h1>
            <p>Sign in to your EcomPro account</p>
        </div>
        
        <div class="card-body">
            <form action="LoginPageController" method="post">
                <div class="form-section">
                    <div class="section-title">
                        <i class="fas fa-envelope"></i>
                        Login Credentials
                    </div>
                    
                    <div class="form-floating">
                        <input type="email" class="form-control" id="email" name="email" placeholder="Email Address" required>
                        <label for="email">Email Address</label>
                        <div class="text-danger">${EmailError}</div>
                    </div>
                    
                    <div class="password-field">
                        <input type="password" class="password-input" id="password" name="password" placeholder=" " required>
                        <label class="password-label" for="password">Password</label>
                        <div class="text-danger">${PasswordError}</div>
             
                       
                    </div>
                    
                    <div class="forgot-password">
                        <a href="ForgotPassword.jsp">Forgot Password?</a>
                    </div>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" class="form-check-input" id="remember" name="remember">
                    <label class="form-check-label" for="remember">
                        Remember me
                    </label>
                </div>
                
                <button type="submit" class="btn btn-primary btn-login">
                    <i class="fas fa-sign-in-alt me-2"></i>Sign In
                </button>
            </form>
            
            <div class="signup-link">
                Don't have an account? <a href="SignupPage.jsp">Create Account</a>
            </div>
        </div>
    </div>
   
</body>
</html>