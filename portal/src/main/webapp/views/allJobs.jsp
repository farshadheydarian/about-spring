<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>همه مشاغل - کارجویی</title>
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
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 50px 0;
            text-align: center;
        }
        .search-box {
            max-width: 800px;
            margin: -30px auto 40px;
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            position: relative;
            z-index: 10;
        }
        .job-card {
            transition: transform 0.3s ease;
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            height: 100%;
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
        .filter-section {
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        .filter-title {
            font-weight: 600;
            margin-bottom: 15px;
            color: #495057;
        }
        .pagination {
            margin-top: 40px;
        }
        .page-link {
            color: #667eea;
            border-radius: 5px;
            margin: 0 3px;
        }
        .page-item.active .page-link {
            background-color: #667eea;
            border-color: #667eea;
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
        .filter-tag {
            display: inline-block;
            background-color: #e9ecef;
            padding: 5px 12px;
            border-radius: 20px;
            margin: 0 5px 10px 0;
            font-size: 0.9rem;
        }
        .filter-tag i {
            margin-left: 5px;
            cursor: pointer;
            color: #6c757d;
        }
        .filter-tag i:hover {
            color: #dc3545;
        }
        .job-count {
            background-color: #667eea;
            color: white;
            padding: 3px 8px;
            border-radius: 15px;
            font-size: 0.8rem;
            margin-right: 10px;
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
                <li class="nav-item"><a class="nav-link active" href="allJobs.jsp"><i class="fas fa-briefcase me-1"></i> همه مشاغل</a></li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-star me-1"></i> مشاغل برتر</a></li>
                <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-blog me-1"></i> وبلاگ</a></li>
                <li class="nav-item"><a class="nav-link btn btn-outline-light me-2" href="#"><i class="fas fa-user me-1"></i> ورود / ثبت نام</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Page Header -->
<section class="page-header">
    <div class="container">
        <h1 class="display-5 mb-3"><i class="fas fa-briefcase me-3"></i>همه مشاغل</h1>
        <p class="lead">همه مشاغل موجود در پلتفرم کارجویی را در اینجا مشاهده کنید</p>
    </div>
</section>

<!-- Search Box -->
<div class="search-box">
    <form action="allJobs.jsp" method="get">
        <div class="row g-3">
            <div class="col-md-5">
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-search"></i></span>
                    <input type="text" class="form-control" placeholder="عنوان شغل یا شرکت..." name="keyword" value="${param.keyword}">
                </div>
            </div>
            <div class="col-md-3">
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-map-marker-alt"></i></span>
                    <select class="form-select" name="city">
                        <option value="">همه شهرها</option>
                        <option value="تهران" ${param.city == 'تهران' ? 'selected' : ''}>تهران</option>
                        <option value="مشهد" ${param.city == 'مشهد' ? 'selected' : ''}>مشهد</option>
                        <option value="اصفهان" ${param.city == 'اصفهان' ? 'selected' : ''}>اصفهان</option>
                        <option value="کرج" ${param.city == 'کرج' ? 'selected' : ''}>کرج</option>
                        <option value="شیراز" ${param.city == 'شیراز' ? 'selected' : ''}>شیراز</option>
                    </select>
                </div>
            </div>
            <div class="col-md-3">
                <div class="input-group">
                    <span class="input-group-text"><i class="fas fa-chart-line"></i></span>
                    <select class="form-select" name="experience">
                        <option value="">سطح تجربه</option>
                        <option value="تازه‌کار" ${param.experience == 'تازه‌کار' ? 'selected' : ''}>تازه‌کار</option>
                        <option value="متوسط" ${param.experience == 'متوسط' ? 'selected' : ''}>متوسط</option>
                        <option value="حرفه‌ای" ${param.experience == 'حرفه‌ای' ? 'selected' : ''}>حرفه‌ای</option>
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

<!-- Main Content -->
<section class="py-4">
    <div class="container">
        <div class="row">
            <!-- Sidebar Filters -->
            <div class="col-lg-3 col-md-4 mb-4">
                <div class="filter-section">
                    <h5 class="filter-title"><i class="fas fa-filter me-2"></i>فیلترها</h5>

                    <!-- Job Type Filter -->
                    <div class="mb-4">
                        <h6 class="mb-3">نوع شغل</h6>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="fullTime" name="jobType" value="تمام وقت">
                            <label class="form-check-label" for="fullTime">تمام وقت</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="partTime" name="jobType" value="پاره وقت">
                            <label class="form-check-label" for="partTime">پاره وقت</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="project" name="jobType" value="پروژه‌ای">
                            <label class="form-check-label" for="project">پروژه‌ای</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="remote" name="jobType" value="دورکاری">
                            <label class="form-check-label" for="remote">دورکاری</label>
                        </div>
                    </div>

                    <!-- Salary Range Filter -->
                    <div class="mb-4">
                        <h6 class="mb-3">محدوده حقوق</h6>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="salary" id="salary1" value="0-5">
                            <label class="form-check-label" for="salary1">تا 5 میلیون</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="salary" id="salary2" value="5-10">
                            <label class="form-check-label" for="salary2">5 تا 10 میلیون</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="salary" id="salary3" value="10+">
                            <label class="form-check-label" for="salary3">بیشتر از 10 میلیون</label>
                        </div>
                    </div>

                    <!-- Category Filter -->
                    <div class="mb-4">
                        <h6 class="mb-3">دسته‌بندی</h6>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="cat1" value="فناوری اطلاعات">
                            <label class="form-check-label" for="cat1">فناوری اطلاعات</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="cat2" value="بازاریابی">
                            <label class="form-check-label" for="cat2">بازاریابی</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="cat3" value="مالی">
                            <label class="form-check-label" for="cat3">مالی</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="cat4" value="منابع انسانی">
                            <label class="form-check-label" for="cat4">منابع انسانی</label>
                        </div>
                    </div>

                    <button type="button" class="btn btn-primary w-100">اعمال فیلترها</button>
                </div>
            </div>

            <!-- Job Listings -->
            <div class="col-lg-9 col-md-8">
                <!-- Active Filters -->
                <c:if test="${not empty param.keyword or not empty param.city or not empty param.experience}">
                    <div class="mb-4">
                        <h6 class="mb-3">فیلترهای فعال:</h6>
                        <c:if test="${not empty param.keyword}">
                            <span class="filter-tag">
                                ${param.keyword}
                                <i class="fas fa-times"></i>
                            </span>
                        </c:if>
                        <c:if test="${not empty param.city}">
                            <span class="filter-tag">
                                ${param.city}
                                <i class="fas fa-times"></i>
                            </span>
                        </c:if>
                        <c:if test="${not empty param.experience}">
                            <span class="filter-tag">
                                ${param.experience}
                                <i class="fas fa-times"></i>
                            </span>
                        </c:if>
                    </div>
                </c:if>

                <!-- Results Count -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="mb-0">
                        <i class="fas fa-briefcase me-2"></i>
                        مشاغل یافت شده
                        <span class="job-count">${jobCount != null ? jobCount : '24'}</span>
                    </h5>
                    <div class="dropdown">
                        <button class="btn btn-outline-secondary dropdown-toggle" type="button" id="sortDropdown" data-bs-toggle="dropdown">
                            <i class="fas fa-sort me-1"></i> مرتب‌سازی
                        </button>
                        <ul class="dropdown-menu" aria-labelledby="sortDropdown">
                            <li><a class="dropdown-item" href="#">جدیدترین</a></li>
                            <li><a class="dropdown-item" href="#">قدیمی‌ترین</a></li>
                            <li><a class="dropdown-item" href="#">بیشترین حقوق</a></li>
                            <li><a class="dropdown-item" href="#">کمترین حقوق</a></li>
                        </ul>
                    </div>
                </div>

                <!-- Check if jobList is empty -->
                <c:choose>
                    <c:when test="${empty jobList}">
                        <div class="no-jobs">
                            <i class="fas fa-briefcase"></i>
                            <h3>هیچ شغلی یافت نشد</h3>
                            <p>متأسفانه با فیلترهای انتخاب شده هیچ شغلی یافت نشد. لطفاً فیلترها را تغییر دهید.</p>
                            <a href="allJobs.jsp" class="btn btn-primary mt-3">
                                <i class="fas fa-redo me-1"></i> بازنشانی فیلترها
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="row g-4">
                            <!-- Loop through jobList -->
                            <c:forEach items="${jobList}" var="job">
                                <div class="col-md-6 col-lg-4">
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
                                            <div class="mt-3">
                                                <small class="text-muted">
                                                    <i class="fas fa-calendar-alt me-1"></i> ${job.postDate}
                                                </small>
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
                        <nav aria-label="Job pagination" class="mt-5">
                            <ul class="pagination justify-content-center">
                                <li class="page-item disabled">
                                    <a class="page-link" href="#" tabindex="-1">
                                        <i class="fas fa-chevron-right"></i>
                                    </a>
                                </li>
                                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                <li class="page-item"><a class="page-link" href="#">3</a></li>
                                <li class="page-item"><a class="page-link" href="#">4</a></li>
                                <li class="page-item"><a class="page-link" href="#">5</a></li>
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

<!-- Footer -->
<footer class="bg-dark text-white py-4 mt-5">
    <div class="container text-center">
        <p><i class="fas fa-copyright me-1"></i> 2025 کارجوئی | تمام حقوق محفوظ است.</p>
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