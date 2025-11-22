<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ثبت نام - کارجویی</title>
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
        .register-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 50px 0;
        }
        .register-container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            max-width: 1000px;
            width: 100%;
        }
        .register-image {
            background-image: url('https://images.unsplash.com/photo-1521791136064-7986c2920216?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80');
            background-size: cover;
            background-position: center;
            min-height: 500px;
            position: relative;
        }
        .register-image::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.8) 0%, rgba(118, 75, 162, 0.8) 100%);
        }
        .register-content {
            padding: 40px;
        }
        .register-logo {
            text-align: center;
            margin-bottom: 30px;
        }
        .register-logo i {
            font-size: 3rem;
            color: #667eea;
            margin-bottom: 10px;
        }
        .register-logo h2 {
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
        .btn-register {
            background: linear-gradient(to right, #667eea, #764ba2);
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: 600;
            width: 100%;
            margin-bottom: 20px;
        }
        .btn-register:hover {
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
        .social-register {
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
        .register-footer {
            text-align: center;
            margin-top: 20px;
            color: #6c757d;
        }
        .register-footer a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }
        .register-footer a:hover {
            text-decoration: underline;
        }
        .form-check-input:checked {
            background-color: #667eea;
            border-color: #667eea;
        }
        .alert {
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .password-strength {
            height: 5px;
            border-radius: 5px;
            margin-top: 5px;
            margin-bottom: 15px;
        }
        .strength-weak {
            background-color: #dc3545;
            width: 33.33%;
        }
        .strength-medium {
            background-color: #ffc107;
            width: 66.66%;
        }
        .strength-strong {
            background-color: #28a745;
            width: 100%;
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
            .register-image {
                min-height: 300px;
            }
        }
        @media (max-width: 768px) {
            .register-container {
                margin: 20px;
            }
            .register-content {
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
                <li class="nav-item"><a class="nav-link btn btn-outline-light me-2" href="login.jsp"><i class="fas fa-sign-in-alt me-1"></i> ورود</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Register Section -->
<section class="register-section">
    <div class="container">
        <div class="register-container">
            <div class="row g-0">
                <!-- Left Side - Image -->
                <div class="col-lg-5 d-none d-lg-block">
                    <div class="register-image"></div>
                </div>

                <!-- Right Side - Register Form -->
                <div class="col-lg-7">
                    <div class="register-content">
                        <div class="register-logo">
                            <i class="fas fa-user-plus"></i>
                            <h2>ایجاد حساب کاربری</h2>
                            <p class="text-muted">برای شروع، اطلاعات خود را وارد کنید</p>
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

                        <!-- Register Form -->
                        <form action="register" method="post">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="input-group mb-3">
                                        <span class="input-group-text"><i class="fas fa-user"></i></span>
                                        <input type="text" class="form-control" placeholder="نام" name="firstName" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="input-group mb-3">
                                        <span class="input-group-text"><i class="fas fa-user"></i></span>
                                        <input type="text" class="form-control" placeholder="نام خانوادگی" name="lastName" required>
                                    </div>
                                </div>
                            </div>

                            <div class="input-group mb-3">
                                <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                <input type="email" class="form-control" placeholder="ایمیل" name="email" required>
                            </div>

                            <div class="input-group mb-3">
                                <span class="input-group-text"><i class="fas fa-phone"></i></span>
                                <input type="tel" class="form-control" placeholder="شماره تلفن" name="phone" required>
                            </div>

                            <div class="input-group mb-3">
                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                <input type="password" class="form-control" placeholder="رمز عبور" name="password" id="password" required>
                            </div>
                            <div class="password-strength" id="passwordStrength"></div>

                            <div class="input-group mb-3">
                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                <input type="password" class="form-control" placeholder="تکرار رمز عبور" name="confirmPassword" required>
                            </div>

                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="terms" name="terms" required>
                                <label class="form-check-label" for="terms">
                                    با <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">شرایط و قوانین</a> موافقم
                                </label>
                            </div>

                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="newsletter" name="newsletter">
                                <label class="form-check-label" for="newsletter">
                                    مایل به دریافت خبرنامه هستم
                                </label>
                            </div>

                            <button type="submit" class="btn btn-primary btn-register">
                                <i class="fas fa-user-plus me-2"></i> ثبت نام
                            </button>
                        </form>

                        <div class="divider">
                            <span>یا ثبت نام با</span>
                        </div>

                        <!-- Social Register -->
                        <div class="social-register">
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

                        <div class="register-footer">
                            <p>حساب کاربری دارید؟ <a href="login.jsp">وارد شوید</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Terms and Conditions Modal -->
<div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="termsModalLabel">شرایط و قوانین استفاده</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <h6>مقدمه</h6>
                <p>به سایت کارجویی خوش آمدید. با استفاده از این سایت، شما با شرایط و قوانین زیر موافقت می‌کنید.</p>

                <h6>شرایط استفاده</h6>
                <p>1. شما متعهد می‌شوید که اطلاعات واقعی و دقیقی را در هنگام ثبت نام ارائه دهید.</p>
                <p>2. مسئولیت حفظ امنیت حساب کاربری بر عهده شماست.</p>
                <p>3. شما موافقت می‌کنید که از این سایت برای فعالیت‌های غیرقانونی استفاده نکنید.</p>

                <h6>حریم خصوصی</h6>
                <p>1. ما اطلاعات شخصی شما را محرمانه نگه می‌داریم و آن را به اشتراک نمی‌گذاریم.</p>
                <p>2. اطلاعات شما فقط برای ارائه خدمات بهتر استفاده می‌شود.</p>

                <h6>کپی‌رایت</h6>
                <p>تمام محتوای این سایت متعلق به کارجویی است و استفاده از آن بدون مجوز ممنوع است.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">بستن</button>
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal" onclick="document.getElementById('terms').checked=true;">موافقم</button>
            </div>
        </div>
    </div>
</div>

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
<script>
    // Password strength checker
    document.getElementById('password').addEventListener('input', function() {
        const password = this.value;
        const strengthMeter = document.getElementById('passwordStrength');

        // Reset classes
        strengthMeter.className = 'password-strength';

        if (password.length === 0) {
            return;
        }

        // Check password strength
        if (password.length < 6) {
            strengthMeter.classList.add('strength-weak');
        } else if (password.length < 10) {
            strengthMeter.classList.add('strength-medium');
        } else {
            strengthMeter.classList.add('strength-strong');
        }
    });
</script>
</body>
</html>