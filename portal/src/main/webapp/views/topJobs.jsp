<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>مشاغل برتر - کارجویی</title>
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
        .featured-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        .featured-header::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url('data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAlIiBoZWlnaHQ9IjEwMCUiPjxkZWZzPjxwYXR0ZXJuIGlkPSJwYXR0ZXJuIiB3aWR0aD0iNDAiIGhlaWdodD0iNDAiIHBhdHRlcm5Vbml0cz0idXNlclNwYWNlT25Vc2UiIHBhdHRlcm5UcmFuc2Zvcm09InJvdGF0ZSg0NSkiPjxyZWN0IHg9IjAiIHk9IjAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0icmdiYSgyNTUsMjU1LDI1NSwwLjA1KSIvPjwvcGF0ZXJuPjwvZGVmcz48cmVjdCB3aWR0aD0iMTAwJSIgaGVpZ2h0PSIxMDAlIiBmaWxsPSJ1cmwoI3BhdHRlcm4pIi8+PC9zdmc+');
            opacity: 0.1;
        }
        .featured-header .container {
            position: relative;
            z-index: 1;
        }
        .featured-badge {
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            display: inline-block;
            margin-bottom: 15px;
        }
        .job-card {
            transition: all 0.3s ease;
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            height: 100%;
            position: relative;
        }
        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
        }
        .job-card.featured {
            border: 2px solid #ffc107;
        }
        .featured-ribbon {
            position: absolute;
            top: 15px;
            left: -30px;
            background: #ffc107;
            color: #212529;
            padding: 5px 30px;
            transform: rotate(-45deg);
            font-size: 0.8rem;
            font-weight: bold;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            z-index: 1;
        }
        .job-card .card-body {
            padding: 1.5rem;
        }
        .job-card .card-title {
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        .job-card .company-logo {
            width: 50px;
            height: 50px;
            border-radius: 8px;
            object-fit: cover;
            margin-left: 15px;
        }
        .job-meta {
            display: flex;
            align-items: center;
            margin-top: 1rem;
        }
        .job-meta-item {
            display: flex;
            align-items: center;
            margin-left: 1rem;
            color: #6c757d;
            font-size: 0.9rem;
        }
        .job-meta-item i {
            margin-left: 5px;
        }
        .job-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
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
        .category-section {
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        .category-title {
            font-weight: 600;
            margin-bottom: 15px;
            color: #495057;
        }
        .category-item {
            display: flex;
            align-items: center;
            padding: 10px 15px;
            border-radius: 8px;
            margin-bottom: 10px;
            transition: all 0.2s ease;
            cursor: pointer;
        }
        .category-item:hover {
            background-color: #f8f9fa;
            transform: translateX(5px);
        }
        .category-item.active {
            background-color: #e9ecef;
            border-right: 3px solid #667eea;
        }
        .category-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-left: 15px;
            font-size: 1.2rem;
        }
        .tech-icon {
            background-color: #e3f2fd;
            color: #1976d2;
        }
        .marketing-icon {
            background-color: #e8f5e9;
            color: #388e3c;
        }
        .finance-icon {
            background-color: #fff3e0;
            color: #f57c00;
        }
        .design-icon {
            background-color: #f3e5f5;
            color: #7b1fa2;
        }
        .management-icon {
            background-color: #e0f7fa;
            color: #00acc1;
        }
        .other-icon {
            background-color: #efebe9;
            color: #5d4037;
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
            padding: 60px 0;
            color: #6c757d;
        }
        .no-jobs i {
            font-size: 5rem;
            margin-bottom: 20px;
            color: #dee2e6;
        }
        .featured-stats {
            display: flex;
            justify-content: center;
            margin-top: 30px;
        }
        .stat-item {
            text-align: center;
            padding: 0 20px;
        }
        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: #ffc107;
        }
        .stat-label {
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
            <i class="fas fa-briefcase brand-icon me-2"></i>
            <span>کارجویی</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fas fa-home me-1"></i> خانه</a></li>
                <li class="nav-item"><a class="nav-link" href="search.jsp"><i class="fas fa-search me-1"></i> جستجو شغل</a></li>
                <li class="nav-item"><a class="nav-link active" href="featuredJobs.jsp"><i class="fas fa-star me-1"></i> مشاغل برتر</a></li>
                <li class="nav-item"><a class="nav-link" href="allJobs.jsp"><i class="fas fa-briefcase me-1"></i> همه مشاغل</a></li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-blog me-1"></i> وبلاگ</a></li>
                <li class="nav-item"><a class="nav-link btn btn-outline-light me-2" href="#"><i class="fas fa-user me-1"></i> ورود / ثبت نام</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Featured Jobs Header -->
<section class="featured-header">
    <div class="container">
        <span class="featured-badge"><i class="fas fa-trophy me-1"></i> مشاغل ویژه و برتر</span>
        <h1 class="display-4 mb-3">مشاغل برتر هفته</h1>
        <p class="lead mb-4">بهترین فرصت‌های شغلی منتخب توسط تیم کارجویی</p>

        <div class="featured-stats">
            <div class="stat-item">
                <div class="stat-number">50+</div>
                <div class="stat-label">شرکت معتبر</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">200+</div>
                <div class="stat-label">فرصت شغلی</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">1000+</div>
                <div class="stat-label">متقاضی موفق</div>
            </div>
        </div>
    </div>
</section>

<!-- Main Content -->
<section class="py-5">
    <div class="container">
        <div class="row">
            <!-- Sidebar Categories -->
            <div class="col-lg-3 col-md-4 mb-4">
                <div class="category-section">
                    <h5 class="category-title"><i class="fas fa-list me-2"></i>دسته‌بندی مشاغل</h5>

                    <div class="category-item active">
                        <div class="category-icon tech-icon">
                            <i class="fas fa-laptop-code"></i>
                        </div>
                        <div>
                            <div>فناوری اطلاعات</div>
                            <small class="text-muted">45 شغل</small>
                        </div>
                    </div>

                    <div class="category-item">
                        <div class="category-icon marketing-icon">
                            <i class="fas fa-bullhorn"></i>
                        </div>
                        <div>
                            <div>بازاریابی و فروش</div>
                            <small class="text-muted">32 شغل</small>
                        </div>
                    </div>

                    <div class="category-item">
                        <div class="category-icon finance-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <div>
                            <div>مالی و حسابداری</div>
                            <small class="text-muted">28 شغل</small>
                        </div>
                    </div>

                    <div class="category-item">
                        <div class="category-icon design-icon">
                            <i class="fas fa-paint-brush"></i>
                        </div>
                        <div>
                            <div>طراحی و خلاقیت</div>
                            <small class="text-muted">22 شغل</small>
                        </div>
                    </div>

                    <div class="category-item">
                        <div class="category-icon management-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div>
                            <div>مدیریت و منابع انسانی</div>
                            <small class="text-muted">18 شغل</small>
                        </div>
                    </div>

                    <div class="category-item">
                        <div class="category-icon other-icon">
                            <i class="fas fa-ellipsis-h"></i>
                        </div>
                        <div>
                            <div>سایر مشاغل</div>
                            <small class="text-muted">15 شغل</small>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Featured Jobs -->
            <div class="col-lg-9 col-md-8">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="mb-0">
                        <i class="fas fa-fire text-warning me-2"></i>
                        مشاغل ویژه این هفته
                    </h5>
                    <div class="dropdown">
                        <button class="btn btn-outline-secondary dropdown-toggle" type="button" id="sortDropdown" data-bs-toggle="dropdown">
                            <i class="fas fa-sort me-1"></i> مرتب‌سازی
                        </button>
                        <ul class="dropdown-menu" aria-labelledby="sortDropdown">
                            <li><a class="dropdown-item" href="#">محبوب‌ترین</a></li>
                            <li><a class="dropdown-item" href="#">جدیدترین</a></li>
                            <li><a class="dropdown-item" href="#">بیشترین حقوق</a></li>
                            <li><a class="dropdown-item" href="#">به زودی پایان می‌یابد</a></li>
                        </ul>
                    </div>
                </div>

                <!-- Check if featuredJobs is empty -->
                <c:choose>
                    <c:when test="${empty featuredJobs}">
                        <div class="no-jobs">
                            <i class="fas fa-star"></i>
                            <h3>هیچ شغل برتری یافت نشد</h3>
                            <p>در حال حاضر هیچ شغل برتری در لیست وجود ندارد. لطفاً بعداً دوباره بررسی کنید.</p>

                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="row g-4">
                            <!-- Loop through featuredJobs -->
                            <c:forEach items="${featuredJobs}" var="job" varStatus="status">
                                <div class="col-md-6">
                                    <div class="card job-card ${status.index < 3 ? 'featured' : ''}">
                                        <c:if test="${status.index < 3}">
                                            <div class="featured-ribbon">برتر</div>
                                        </c:if>
                                        <div class="job-badge ${job.typeClass}">
                                            <i class="${job.typeIcon} me-1"></i> ${job.type}
                                        </div>
                                        <div class="card-body">
                                            <div class="d-flex align-items-center mb-3">
                                                <img src="https://picsum.photos/seed/${job.company}/50/50.jpg" alt="${job.company}" class="company-logo">
                                                <div>
                                                    <h5 class="card-title mb-0">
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
                                                    <p class="text-muted mb-0">${job.company}</p>
                                                </div>
                                            </div>

                                            <p class="card-text">${job.description}</p>

                                            <div class="job-meta">
                                                <div class="job-meta-item">
                                                    <i class="fas fa-map-marker-alt text-danger"></i>
                                                    <span>${job.location}</span>
                                                </div>
                                                <div class="job-meta-item">
                                                    <i class="fas fa-money-bill-wave text-success"></i>
                                                    <span>${job.salary}</span>
                                                </div>
                                            </div>

                                            <div class="job-meta mt-2">
                                                <div class="job-meta-item">
                                                    <i class="fas fa-clock text-info"></i>
                                                    <span>${job.formattedPostDate}</span>
                                                </div>
                                                <div class="job-meta-item">
                                                    <i class="fas fa-eye text-secondary"></i>
                                                    <span>${job.views} بازدید</span>
                                                </div>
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

                        <!-- Pagination -->
                        <nav aria-label="Featured jobs pagination" class="mt-5">
                            <ul class="pagination justify-content-center">
                                <li class="page-item disabled">
                                    <a class="page-link" href="#" tabindex="-1">
                                        <i class="fas fa-chevron-right"></i>
                                    </a>
                                </li>
                                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                <li class="page-item"><a class="page-link" href="#">3</a></li>
                                <li class="page-item">
                                    <a class="page-link" href="#">
                                        <i class="fas fa-chevron-left"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</section>

<!-- Call to Action Section -->
<section class="py-5 bg-light">
    <div class="container text-center">
        <h3 class="mb-3">آیا به دنبال شغل رویایی خود هستید؟</h3>
        <p class="lead mb-4">با ثبت رزومه در کارجویی، بهترین فرصت‌های شغلی را از دست ندهید!</p>
        <a href="#" class="btn btn-primary btn-lg px-4">
            <i class="fas fa-user-plus me-2"></i> ثبت نام و ساخت رزومه
        </a>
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