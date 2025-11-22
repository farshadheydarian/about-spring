<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>کارجویی - بازار کار ایران</title>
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
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 80px 0;
            text-align: center;
        }
        .search-box {
            max-width: 600px;
            margin: 30px auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        .job-card {
            transition: transform 0.3s ease;
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
        }
        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        .navbar-brand img {
            height: 40px;
        }
        .btn-primary {
            background: linear-gradient(to right, #667eea, #764ba2);
            border: none;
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
        .g-3 > .col-md-5 {
            padding-right: 0;
        }
        /* Icon enhancements */
        .search-icon {
            font-size: 1.2rem;
        }
        .location-icon {
            font-size: 1rem;
            margin-left: 5px;
        }
        .social-icons a {
            font-size: 1.5rem;
            transition: all 0.3s ease;
        }
        .social-icons a:hover {
            transform: translateY(-3px);
            color: #667eea !important;
        }
        .job-card .card-title i {
            color: #667eea;
            margin-left: 8px;
        }
        .brand-icon {
            font-size: 1.5rem;
            color: #ffc107;
        }
        .no-jobs {
            text-align: center;
            padding: 40px 0;
            color: #6c757d;
        }
        .no-jobs i {
            font-size: 4rem;
            margin-bottom: 20px;
            color: #dee2e6;
        }
    </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="#">
            <i class="fas fa-briefcase brand-icon me-2"></i>
            <span>کارجویی</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="home"><i class="fas fa-home me-1"></i> خانه</a></li>
                <li class="nav-item"><a class="nav-link" href="search"><i class="fas fa-search me-1"></i> جستجو شغل</a></li>
                <li class="nav-item"><a class="nav-link" href="topJobs"><i class="fas fa-star me-1"></i> مشاغل برتر</a></li>
                <li class="nav-item"><a class="nav-link" href="blog"><i class="fas fa-blog me-1"></i> وبلاگ</a></li>
                <li class="nav-item"><a class="nav-link btn btn-outline-light me-2" href="logIn"><i class="fas fa-user me-1"></i> ورود / ثبت نام</a></li>
            </ul>
        </div>
    </div>
</nav>
<!-- Hero Section with Search Box -->
<section class="hero-section">
    <div class="container">
        <h1 class="display-4 mb-4"><i class="fas fa-briefcase me-3"></i>بهترین شغل‌ها در دسترس شما!</h1>
        <p class="lead mb-5">هر روز هزاران شغل جدید منتشر می‌شود. همین الان شروع کنید!</p>
        <div class="search-box">
            <form action="search.jsp" method="get">
                <div class="row g-3">
                    <div class="col-md-5">
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-search"></i></span>
                            <input type="text" class="form-control" placeholder="عنوان شغل یا شرکت..." name="keyword">
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-map-marker-alt"></i></span>
                            <select class="form-select" name="city">
                                <option selected>همه شهرها</option>
                                <option>تهران</option>
                                <option>مشهد</option>
                                <option>اصفهان</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-chart-line"></i></span>
                            <select class="form-select" name="experience">
                                <option selected>سطح تجربه</option>
                                <option>تازه‌کار</option>
                                <option>متوسط</option>
                                <option>حرفه‌ای</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-1">
                        <button type="submit" class="btn btn-primary h-100 w-100">
                            <i class="fas fa-search search-icon"></i>
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</section>
<!-- Featured Jobs Section -->
<section class="py-5">
    <div class="container">
        <h2 class="text-center mb-5"><i class="fas fa-fire text-warning me-2"></i>مشاغل برتر امروز</h2>

        <!-- Check if jobList is empty -->
        <c:choose>
            <c:when test="${empty jobList}">
                <div class="no-jobs">
                    <i class="fas fa-briefcase"></i>
                    <h3>هیچ شغلی یافت نشد</h3>
                    <p>در حال حاضر هیچ شغلی در لیست وجود ندارد. لطفاً بعداً دوباره بررسی کنید.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-4">
                    <!-- Loop through jobList -->
                    <c:forEach items="${jobList}" var="job">
                        <div class="col-md-4 col-sm-6">
                            <div class="card job-card h-100">
                                <div class="card-body">
                                    <h5 class="card-title">
                                        <c:choose>
                                            <c:when test="${job.icon != null}">
                                                <i class="${job.icon}"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="fas fa-briefcase"></i>
                                            </c:otherwise>
                                        </c:choose>
                                        ${job.title}
                                    </h5>
                                    <p class="card-text text-muted">
                                        <i class="fas fa-building me-1"></i> ${job.company}
                                    </p>
                                    <div class="d-flex justify-content-between align-items-center mt-3">
                                        <span>
                                            <i class="fas fa-map-marker-alt text-danger location-icon"></i> ${job.location}
                                        </span>
                                        <span class="badge ${job.typeClass}">
                                            <i class="${job.typeIcon} me-1"></i> ${job.type}
                                        </span>
                                    </div>
                                </div>
                                <div class="card-footer bg-white border-top-0">
                                    <a href="jobDetails.jsp?id=${job.id}" class="btn btn-outline-primary w-100">
                                        <i class="fas fa-eye me-1"></i> مشاهده جزئیات
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="text-center mt-5">
            <a href="all" class="btn btn-primary px-4 py-2">
                <i class="fas fa-th-list me-2"></i> مشاهده همه مشاغل
            </a>
        </div>
    </div>
</section>
<!-- Footer -->
<footer class="bg-dark text-white py-4 mt-5">
    <div class="container text-center">
        <p><i class="fas fa-copyright me-1"></i> 2023 کارجوئی | تمام حقوق محفوظ است.</p>
        <div class="mt-3 social-icons">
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