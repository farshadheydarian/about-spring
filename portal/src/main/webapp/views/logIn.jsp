<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ورود به حساب کاربری - کارجویی</title>
    <!-- CDN Libraries -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Vazirmatn:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.rtl.min.css" rel="stylesheet">
    <style>
        /* Custom Styles */
        body {
            font-family: 'Vazirmatn', sans-serif;
            background-color: #f8f9fa;
            text-align: right;
        }
        .login-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 50px 0;
        }
        .login-container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            max-width: 1000px;
            width: 100%;
        }
        .login-image {
            background-image: url('https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80');
            background-size: cover;
            background-position: center;
            min-height: 500px;
            position: relative;
        }
        .login-image::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.8) 0%, rgba(118, 75, 162, 0.8) 100%);
        }
        .login-content {
            padding: 40px;
        }
        .login-logo {
            text-align: center;
            margin-bottom: 30px;
        }
        .login-logo i {
            font-size: 3rem;
            color: #667eea;
            margin-bottom: 10px;
        }
        .login-logo h2 {
            font-weight: 700;
            color: #333;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px 15px;
            border: 1px solid #e0e0e0;
            margin-bottom: 20px;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .input-group-text {
            background-color: #f8f9fa;
            border: 1px solid #e0e0e0;
            border-radius: 10px 0 0 10px;
        }
        .btn-login {
            background: linear-gradient(to right, #667eea, #764ba2);
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: 600;
            width: 100%;
            margin-bottom: 20px;
        }
        .btn-login:hover {
            background: linear-gradient(to right, #5a67d8, #6b46c1);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        .divider {
            display: flex;
            align-items: center;
            margin: 20px 0;
        }
        .divider::before,
        .divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background-color: #e0e0e0;
        }
        .divider span {
            padding: 0 15px;
            color: #6c757d;
            font-size: 0.9rem;
        }
        .social-login {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 20px;
        }
        .social-btn {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            color: white;
            transition: all 0.3s ease;
        }
        .social-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .google-btn {
            background-color: #db4437;
        }
        .facebook-btn {
            background-color: #3b5998;
        }
        .linkedin-btn {
            background-color: #0077b5;
        }
        .login-footer {
            text-align: center;
            margin-top: 20px;
            color: #6c757d;
        }
        .login-footer a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }
        .login-footer a:hover {
            text-decoration: underline;
        }
        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .form-check-input:checked {
            background-color: #667eea;
            border-color: #667eea;
        }
        .alert {
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .navbar-brand img {
            height: 40px;
        }
        .btn-outline-light {
            border-color: rgba(255, 255, 255, 0.6);
        }
        /* RTL-specific styles */
        .navbar-nav {
            padding-right: 0;
        }
        .navbar-nav .nav-link {
            text-align: right;
        }
        .ms-auto {
            margin-left: 0 !important;
            margin-right: auto !important;
        }
        .me-2 {
            margin-right: 0 !important;
            margin-left: 0.5rem !important;
        }
        .mx-2 {
            margin-right: 0.5rem !important;
            margin-left: 0.5rem !important;
        }
        .input-group > .form-control {
            border-radius: 0 10px 10px 0;
        }
        .input-group > .input-group-text {
            border-radius: 0 10px 10px 0;
            border-left: none;
        }
        /* Responsive adjustments */
        @media (max-width: 992px) {
            .login-image {
                min-height: 300px;
            }
        }
        @media (max-width: 768px) {
            .login-container {
                margin: 20px;
            }
            .login-content {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
            <i class="fas fa-briefcase text-warning me-2"></i>
            <span>کارجویی</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fas fa-home me-1"></i> خانه</a></li>
                <li class="nav-item"><a class="nav-link" href="search.jsp"><i class="fas fa-search me-1"></i> جستجو شغل</a></li>
                <li class="nav-item"><a class="nav-link" href="featuredJobs.jsp"><i class="fas fa-star me-1"></i> مشاغل برتر</a></li>
                <li class="nav-item"><a class="nav-link" href="allJobs.jsp"><i class="fas fa-briefcase me-1"></i> همه مشاغل</a></li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-blog me-1"></i> وبلاگ</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Login Section -->
<section class="login-section">
    <div class="container">
        <div class="login-container">
            <div class="row g-0">
                <!-- Left Side - Image -->
                <div class="col-lg-5 d-none d-lg-block">
                    <div class="login-image"></div>
                </div>

                <!-- Right Side - Login Form -->
                <div class="col-lg-7">
                    <div class="login-content">
                        <div class="login-logo">
                            <i class="fas fa-user-circle"></i>
                            <h2>ورود به حساب کاربری</h2>
                            <p class="text-muted">برای دسترسی به حساب خود وارد شوید</p>
                        </div>

                        <!-- Error Message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger" role="alert">
                                <i class="fas fa-exclamation-circle me-2"></i>
                                ${errorMessage}
                            </div>
                        </c:if>

                        <!-- Success Message -->
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success" role="alert">
                                <i class="fas fa-check-circle me-2"></i>
                                ${successMessage}
                            </div>
                        </c:if>

                        <!-- Login Form -->
                        <form action="login" method="post">
                            <div class="input-group mb-3">
                                <span class="input-group-text"><i class="fas fa-user"></i></span>
                                <input type="text" class="form-control" placeholder="نام کاربری یا ایمیل" name="username" required>
                            </div>

                            <div class="input-group mb-3">
                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                <input type="password" class="form-control" placeholder="رمز عبور" name="password" required>
                            </div>

                            <div class="remember-forgot">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="rememberMe" name="rememberMe">
                                    <label class="form-check-label" for="rememberMe">
                                        مرا به خاطر بسپار
                                    </label>
                                </div>
                                <a href="forgot-password.jsp" class="text-decoration-none">رمز عبور را فراموش کرده‌ام؟</a>
                            </div>

                            <button type="submit" class="btn btn-primary btn-login">
                                <i class="fas fa-sign-in-alt me-2"></i> ورود
                            </button>
                        </form>

                        <div class="divider">
                            <span>یا ورود با</span>
                        </div>

                        <!-- Social Login -->
                        <div class="social-login">
                            <a href="#" class="social-btn google-btn">
                                <i class="fab fa-google"></i>
                            </a>
                            <a href="#" class="social-btn facebook-btn">
                                <i class="fab fa-facebook-f"></i>
                            </a>
                            <a href="#" class="social-btn linkedin-btn">
                                <i class="fab fa-linkedin-in"></i>
                            </a>
                        </div>

                        <div class="login-footer">
                            <p>حساب کاربری ندارید؟ <a href="signUp">ثبت نام کنید</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="bg-dark text-white py-4 mt-5">
    <div class="container text-center">
        <p><i class="fas fa-copyright me-1"></i> 2023 کارجوئی | تمام حقوق محفوظ است.</p>
        <div class="mt-3">
            <a href="#" class="text-white mx-3"><i class="fab fa-instagram"></i></a>
            <a href="#" class="text-white mx-3"><i class="fab fa-twitter"></i></a>
            <a href="#" class="text-white mx-3"><i class="fab fa-linkedin"></i></a>
            <a href="#" class="text-white mx-3"><i class="fab fa-telegram"></i></a>
        </div>
    </div>
</footer>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>