<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <!-- متادیتاهای پایه -->
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <meta name="theme-color" content="#5b7cfa"/>
    <title>اپ کاریابی | صفحه اصلی</title>

    <!-- Bootstrap 5 CSS از CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.rtl.min.css" rel="stylesheet"
          integrity="sha384-rbsA2VBKQJn2/5Y2o5uKQmQ0wZLrQ2lqV1JZ3OQd1xFQ5jQe8VQZRQ6xZ9Wq5y+1" crossorigin="anonymous">
    <!-- Bootstrap Icons برای آیکون‌ها -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <!-- فونت (اختیاری) -->
    <link href="https://fonts.googleapis.com/css2?family=Vazirmatn:wght@300;400;600;700&display=swap" rel="stylesheet"/>

    <!-- استایل‌های داخلی برای زیباسازی اختصاصی -->
    <style>
        :root{
            --brand: #5b7cfa;          /* رنگ اصلی مدرن */
            --brand-2: #7a5bfa;        /* رنگ مکمل گرادینت */
            --dark: #0f172a;           /* آبی خیلی تیره برای تیترها */
            --muted: #64748b;          /* خاکستری آبی برای متون فرعی */
            --success: #22c55e;        /* سبز دکمه‌ها/هایلایت */
            --radius: 1.2rem;          /* گردی گوشه‌ها */
            --shadow: 0 10px 25px rgba(16,24,40,.08);
            --shadow-strong: 0 14px 40px rgba(16,24,40,.16);
        }

        *{font-family: "Vazirmatn", system-ui, -apple-system, Segoe UI, Roboto, "Helvetica Neue", Arial, "Noto Sans", "Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol";}

        /* هدر چسبان با شفافیت و پس‌زمینه مات */
        .app-navbar{
            backdrop-filter: saturate(180%) blur(10px);
            background: rgba(255,255,255,.75);
            border-bottom: 1px solid rgba(15,23,42,.06);
        }

        /* سکشن هیرو با گرادینت و شکل موجی پایین */
        .hero{
            position: relative;
            background: radial-gradient(1200px 600px at 80% -20%, rgba(123,97,255,.25), transparent 60%),
                        linear-gradient(135deg, var(--brand), var(--brand-2));
            color: #fff;
            overflow: hidden;
        }
        .hero .glass{
            background: rgba(255,255,255,.12);
            border: 1px solid rgba(255,255,255,.25);
            box-shadow: var(--shadow);
            border-radius: var(--radius);
            backdrop-filter: blur(6px);
        }
        .wave{
            position: absolute; left: 0; right: 0; bottom: -1px; height: 110px;
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="%23ffffff" fill-opacity="1" d="M0,160L40,165.3C80,171,160,181,240,170.7C320,160,400,128,480,117.3C560,107,640,117,720,149.3C800,181,880,235,960,245.3C1040,256,1120,224,1200,202.7C1280,181,1360,171,1400,165.3L1440,160L1440,320L1400,320C1360,320,1280,320,1200,320C1120,320,1040,320,960,320C880,320,800,320,720,320C640,320,560,320,480,320C400,320,320,320,240,320C160,320,80,320,40,320L0,320Z"></path></svg>') no-repeat bottom/cover;
        }

        /* نوار جستجو جذاب */
        .search-wrap{
            box-shadow: var(--shadow-strong);
            border-radius: 999px;
            padding: .5rem;
            background: #fff;
        }
        .search-input{
            border: none !important;
            box-shadow: none !important;
            padding: .9rem 1rem;
        }
        .search-btn{
            border-radius: 999px;
            padding: .8rem 1.4rem;
            box-shadow: var(--shadow);
            transition: transform .15s ease;
        }
        .search-btn:hover{ transform: translateY(-1px); }

        /* کارت‌های شغل برتر */
        .job-card{
            border: 1px solid rgba(15,23,42,.06);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            transition: transform .18s ease, box-shadow .18s ease;
        }
        .job-card:hover{
            transform: translateY(-4px);
            box-shadow: var(--shadow-strong);
        }
        .icon-badge{
            width: 56px; height: 56px; border-radius: 16px;
            display: grid; place-items: center; background: rgba(91,124,250,.12); color:#2b3fff;
        }

        /* دکمه‌های گرد و سایه‌دار */
        .btn-rounded{
            border-radius: 999px;
            box-shadow: var(--shadow);
        }

        /* فوتر حرفه‌ای */
        .app-footer{
            background: #0b1220; color: #cbd5e1;
            border-top: 1px solid rgba(255,255,255,.08);
        }
        .social a{
            width: 40px; height: 40px; border-radius: 999px;
            display: inline-flex; align-items: center; justify-content: center;
            background: rgba(255,255,255,.06); color: #e2e8f0; text-decoration: none;
            transition: transform .15s ease, background .15s ease;
        }
        .social a:hover{ transform: translateY(-2px); background: rgba(255,255,255,.12); }

        /* کمک به دسترسی‌پذیری */
        .visually-hidden-focusable:focus{
            position: static!important; clip: auto!important; height: auto!important; width: auto!important;
        }
    </style>
</head>
<body class="bg-light">

<!-- لینک پرش به محتوا برای دسترسی‌پذیری -->
<a href="#main" class="visually-hidden-focusable position-absolute top-0 start-0 m-3 btn btn-sm btn-light">پرش به محتوا</a>

<!-- ====================== هدر/نوار ناوبری ====================== -->
<nav class="navbar navbar-expand-lg app-navbar sticky-top">
    <div class="container py-2">
        <!-- لوگو -->
        <a class="navbar-brand d-flex align-items-center gap-2 fw-bold" href="#">
            <i class="bi bi-briefcase-fill" style="color: var(--brand); font-size: 1.35rem;"></i>
            <span>جـابـیـنو</span>
        </a>

        <!-- دکمه منوی موبایل -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav"
                aria-controls="mainNav" aria-expanded="false" aria-label="باز/بسته منو">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- منوی اصلی -->
        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 gap-lg-1">
                <li class="nav-item"><a class="nav-link active" aria-current="page" href="#">خانه</a></li>
                <li class="nav-item"><a class="nav-link" href="jobs.jsp">جستجوی شغل</a></li>
                <li class="nav-item"><a class="nav-link" href="register-candidate.jsp">ثبت‌نام کارجو</a></li>
                <li class="nav-item"><a class="nav-link" href="register-employer.jsp">ثبت‌نام کارفرما</a></li>
            </ul>
            <!-- دکمه فراخوان عمل -->
            <div class="d-flex gap-2">
                <a href="post-job.jsp" class="btn btn-success btn-rounded px-3">
                    <i class="bi bi-plus-circle me-1"></i> ثبت فرصت شغلی
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- ====================== سکشن هیرو + نوار جستجو ====================== -->
<header class="hero">
    <div class="container py-5 py-lg-6 position-relative" style="z-index:2;">
        <div class="row align-items-center g-4">
            <div class="col-lg-7 text-white">
                <!-- تیتر اصلی -->
                <h1 class="fw-bold display-5 mb-3">شغل رؤیایی‌ت رو پیدا کن</h1>
                <p class="lead mb-4" style="color:#eef2ff;">
                    بین هزاران آگهی استخدام از شرکت‌های معتبر جستجو کن و مسیر حرفه‌ای‌ات رو بساز.
                </p>

                <!-- نوار سرچ مرکزی -->
                <form action="jobs.jsp" method="get" class="glass p-2 p-sm-3">
                    <!-- نکته: فیلدها نام دارند تا در سرور دریافت شوند -->
                    <div class="search-wrap d-flex flex-column flex-md-row align-items-stretch gap-2">
                        <div class="input-group flex-grow-1">
                            <span class="input-group-text bg-transparent border-0"><i class="bi bi-search"></i></span>
                            <input name="q" type="search" class="form-control search-input" placeholder="عنوان شغل، مهارت یا شرکت...">
                        </div>
                        <div class="input-group flex-grow-1">
                            <span class="input-group-text bg-transparent border-0"><i class="bi bi-geo-alt"></i></span>
                            <input name="city" type="text" class="form-control search-input" placeholder="شهر (اختیاری)">
                        </div>
                        <button class="btn btn-light search-btn fw-semibold">
                            جستجو
                        </button>
                    </div>
                    <!-- راهنمای سریع -->
                    <div class="d-flex flex-wrap gap-2 mt-2">
                        <span class="badge bg-light text-dark">#فرانت‌اند</span>
                        <span class="badge bg-light text-dark">#بک‌اند</span>
                        <span class="badge bg-light text-dark">#دورکاری</span>
                        <span class="badge bg-light text-dark">#کارآموزی</span>
                    </div>
                </form>
            </div>
            <div class="col-lg-5">
                <!-- کارت شیشه‌ای برای آمار/اعتمادسازی -->
                <div class="glass p-4">
                    <div class="row text-center g-3">
                        <div class="col-4">
                            <h3 class="fw-bold mb-0">+۲۷۰۰</h3>
                            <small>فرصت فعال</small>
                        </div>
                        <div class="col-4">
                            <h3 class="fw-bold mb-0">+۸۵۰</h3>
                            <small>شرکت همکار</small>
                        </div>
                        <div class="col-4">
                            <h3 class="fw-bold mb-0">۹۸٪</h3>
                            <small>رضایت کاربران</small>
                        </div>
                    </div>
                    <hr class="text-white-50 my-4"/>
                    <div class="d-flex align-items-center gap-2">
                        <i class="bi bi-shield-check fs-4"></i>
                        <small>تأیید اصالت آگهی‌ها و پشتیبانی ۷×۲۴</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- موج سفید پایین هیرو -->
    <div class="wave"></div>
</header>

<!-- ====================== بخش مشاغل برتر (کارت‌ها) ====================== -->
<main id="main" class="container my-5">
    <!-- تیتر بخش -->
    <div class="d-flex align-items-center justify-content-between mb-3">
        <h2 class="h4 fw-bold text-dark mb-0" style="color:var(--dark)">مشاغل برتر</h2>
        <a class="btn btn-outline-primary btn-rounded" href="jobs.jsp">
            مشاهده همه <i class="bi bi-arrow-left-short"></i>
        </a>
    </div>
    <p class="text-muted mb-4" style="color:var(--muted)!important">
        پیشنهادی بر اساس محبوبیت و نرخ درخواست
    </p>

    <!-- گرید کارت‌ها -->
    <div class="row g-4">
        <!-- کارت نمونه 1 -->
        <div class="col-12 col-md-6 col-lg-4">
            <div class="job-card p-4 h-100 bg-white">
                <div class="d-flex align-items-center gap-3 mb-3">
                    <div class="icon-badge"><i class="bi bi-code-slash fs-4"></i></div>
                    <div>
                        <h3 class="h5 fw-bold mb-1">توسعه‌دهنده فرانت‌اند (React)</h3>
                        <small class="text-muted d-block">تهران | تمام‌وقت | تا ۶۰M</small>
                    </div>
                </div>
                <p class="text-secondary mb-4">دنبال فردی خلاق با تجربه در React، TypeScript و تست خودکار.</p>
                <div class="d-flex justify-content-between align-items-center">
                    <span class="badge text-bg-light">React</span>
                    <a href="job-details.jsp?id=101" class="btn btn-primary btn-rounded">
                        جزئیات بیشتر <i class="bi bi-arrow-left ms-1"></i>
                    </a>
                </div>
            </div>
        </div>

        <!-- کارت نمونه 2 -->
        <div class="col-12 col-md-6 col-lg-4">
            <div class="job-card p-4 h-100 bg-white">
                <div class="d-flex align-items-center gap-3 mb-3">
                    <div class="icon-badge"><i class="bi bi-server fs-4"></i></div>
                    <div>
                        <h3 class="h5 fw-bold mb-1">توسعه‌دهنده بک‌اند (Spring)</h3>
                        <small class="text-muted d-block">شیراز | ریموت | تا ۸۰M</small>
                    </div>
                </div>
                <p class="text-secondary mb-4">مسلط به Spring Boot، JPA/Hibernate و طراحی APIهای مقیاس‌پذیر.</p>
                <div class="d-flex justify-content-between align-items-center">
                    <span class="badge text-bg-light">Spring Boot</span>
                    <a href="job-details.jsp?id=102" class="btn btn-primary btn-rounded">
                        جزئیات بیشتر <i class="bi bi-arrow-left ms-1"></i>
                    </a>
                </div>
            </div>
        </div>

        <!-- کارت نمونه 3 -->
        <div class="col-12 col-md-6 col-lg-4">
            <div class="job-card p-4 h-100 bg-white">
                <div class="d-flex align-items-center gap-3 mb-3">
                    <div class="icon-badge"><i class="bi bi-phone fs-4"></i></div>
                    <div>
                        <h3 class="h5 fw-bold mb-1">Android Developer (Kotlin)</h3>
                        <small class="text-muted d-block">آنلاین | پاره‌وقت | توافقی</small>
                    </div>
                </div>
                <p class="text-secondary mb-4">تجربه MVVM، Coroutines و Jetpack Compose مزیت محسوب می‌شود.</p>
                <div class="d-flex justify-content-between align-items-center">
                    <span class="badge text-bg-light">Kotlin</span>
                    <a href="job-details.jsp?id=103" class="btn btn-primary btn-rounded">
                        جزئیات بیشتر <i class="bi bi-arrow-left ms-1"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- نکته توسعه: نمونه حلقه JSP برای داده‌های داینامیک (اختیاری) -->
    <%--
    <%-- در صورت استفاده از لیست مشاغل از سرور:
        List<Job> topJobs = (List<Job>) request.getAttribute("topJobs");
        for(Job job : topJobs){
    --%>
    <%--
        <div class="col-12 col-md-6 col-lg-4">
          <div class="job-card p-4 h-100 bg-white">
            <div class="d-flex align-items-center gap-3 mb-3">
              <div class="icon-badge"><i class="bi bi-briefcase fs-4"></i></div>
              <div>
                <h3 class="h5 fw-bold mb-1"><%= job.getTitle() %></h3>
                <small class="text-muted d-block"><%= job.getCity() %> | <%= job.getType() %> | <%= job.getSalaryRange() %></small>
              </div>
            </div>
            <p class="text-secondary mb-4"><%= job.getSummary() %></p>
            <div class="d-flex justify-content-between align-items-center">
              <span class="badge text-bg-light"><%= job.getTag() %></span>
              <a href="job-details.jsp?id=<%= job.getId() %>" class="btn btn-primary btn-rounded">جزئیات بیشتر <i class="bi bi-arrow-left ms-1"></i></a>
            </div>
          </div>
        </div>
    --%>
    <%-- } --%>

</main>

<!-- ====================== فراخوان عمل دوم (اختیاری) ====================== -->
<section class="container mb-5">
    <div class="p-4 p-md-5 bg-white rounded-4 shadow-sm d-flex flex-column flex-md-row align-items-center justify-content-between">
        <div>
            <h3 class="fw-bold mb-1" style="color:var(--dark)">کارفرما هستید؟</h3>
            <p class="text-muted mb-0">بهترین استعدادها همین‌جا هستند. تنها در چند دقیقه آگهی‌تان را ثبت کنید.</p>
        </div>
        <a class="btn btn-success btn-rounded px-4 mt-3 mt-md-0" href="post-job.jsp">
            شروع ثبت آگهی <i class="bi bi-rocket-takeoff ms-1"></i>
        </a>
    </div>
</section>

<!-- ====================== فوتر حرفه‌ای ====================== -->
<footer class="app-footer pt-5">
    <div class="container">
        <div class="row g-4">
            <!-- ستون برند و توضیح -->
            <div class="col-12 col-md-6 col-lg-4">
                <div class="d-flex align-items-center gap-2 mb-2">
                    <i class="bi bi-briefcase-fill" style="color:#a5b4fc; font-size: 1.35rem;"></i>
                    <span class="fw-bold text-white">جابینو</span>
                </div>
                <p class="mb-3">پلتفرم هوشمند کاریابی برای اتصال سریع‌تر کارجو و کارفرما.</p>
                <div class="social d-flex gap-2">
                    <a aria-label="تلگرام" href="#"><i class="bi bi-telegram"></i></a>
                    <a aria-label="اینستاگرام" href="#"><i class="bi bi-instagram"></i></a>
                    <a aria-label="لینکدین" href="#"><i class="bi bi-linkedin"></i></a>
                    <a aria-label="گیت‌هاب" href="#"><i class="bi bi-github"></i></a>
                </div>
            </div>

            <!-- لینک‌های مفید -->
            <div class="col-6 col-lg-2">
                <h6 class="text-white mb-3">لینک‌ها</h6>
                <ul class="list-unstyled small">
                    <li><a class="link-light text-decoration-none" href="about.jsp">درباره ما</a></li>
                    <li><a class="link-light text-decoration-none" href="contact.jsp">تماس با ما</a></li>
                    <li><a class="link-light text-decoration-none" href="faq.jsp">سوالات متداول</a></li>
                    <li><a class="link-light text-decoration-none" href="privacy.jsp">حریم خصوصی</a></li>
                </ul>
            </div>

            <!-- اطلاعات تماس -->
            <div class="col-6 col-lg-3">
                <h6 class="text-white mb-3">تماس</h6>
                <ul class="list-unstyled small">
                    <li><i class="bi bi-envelope-open me-1"></i> support@jobino.example</li>
                    <li><i class="bi bi-telephone me-1"></i> ۰۲۱-۱۲۳۴۵۶</li>
                    <li><i class="bi bi-geo-alt me-1"></i> تهران، خیابان مثال، پلاک ۱۰</li>
                </ul>
            </div>

            <!-- خبرنامه -->
            <div class="col-12 col-lg-3">
                <h6 class="text-white mb-3">عضویت در خبرنامه</h6>
                <form class="d-flex gap-2">
                    <input type="email" class="form-control" placeholder="ایمیل شما">
                    <button class="btn btn-primary btn-rounded">عضویت</button>
                </form>
            </div>
        </div>

        <hr class="border-secondary-subtle my-4"/>
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-center pb-4 small">
            <span>© <%= new java.util.GregorianCalendar().get(java.util.Calendar.YEAR) %> جابینو. کلیه حقوق محفوظ است.</span>
            <div class="d-flex gap-3">
                <a class="link-light text-decoration-none" href="terms.jsp">قوانین استفاده</a>
                <a class="link-light text-decoration-none" href="cookies.jsp">کوکی‌ها</a>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 JS (برای کامپوننت‌هایی مثل collapse منو) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>

<!-- اسکریپت کوچک: جلوگیری از ارسال فرم خالی -->
<script>
    // اعتبارسنجی ساده سمت کاربر برای فرم جستجو
    document.querySelectorAll('form[action="jobs.jsp"]').forEach(function (f){
        f.addEventListener('submit', function (e){
            const q = f.querySelector('input[name="q"]');
            if(q && q.value.trim().length === 0){
                e.preventDefault();
                q.focus();
            }
        });
    });
</script>

</body>
</html>
